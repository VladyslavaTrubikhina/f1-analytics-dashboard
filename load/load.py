import duckdb, pandas as pd, os, csv
from pathlib import Path

DB_PATH = '../resources/admexam2.duckdb'
RAW_DATA_PATH = '../resources/raw/'
VALID_TABLES = [
    "race_control_messages",
    "laps",
    "weather",
    "car_data",
    "schedule",
    "session_results",
]

def extract_file_metadata(file_path):
    name = Path(file_path).stem
    parts = name.split('_', 2)

    if len(parts) < 3:
        if name.lower() == "schedule":
            return "schedule", None, None, None
        raise ValueError(f"Filename doesn't match expected pattern: {file_path}")

    date = parts[0]
    event = parts[1].replace('_', ' ').strip()
    rest = parts[2].lower()

    # Determine type and remaining part (table name)
    if rest.startswith("qualifying_"):
        session_type = "Qualifying"
        rest = rest.replace("qualifying_", "")
    elif rest.startswith("race_"):
        session_type = "Race"
        rest = rest.replace("race_", "")
    else:
        session_type = "Unknown"

    # Match table name
    table_name = None
    for valid in VALID_TABLES:
        if valid in rest:
            table_name = valid
            break
        elif valid in name.lower():
            table_name = valid
            break

    if not table_name:
        raise ValueError(f"Unknown table name in: {file_path}")

    return table_name, date, event, session_type

def load_file_to_df(file_path):
    ext = file_path.suffix.lower()
    table, date, event, session_type = extract_file_metadata(file_path)

    if ext == '.csv': df = pd.read_csv(file_path)
    elif ext == '.json': df = pd.read_json(file_path)
    elif ext == '.txt': df = pd.read_csv(file_path, sep=r'\s+', quoting=csv.QUOTE_ALL)
    else: raise TypeError(f"Unsupported format: {ext}")

    df['date'] = date
    df['event'] = event
    df['type'] = session_type
    return table, df

def main():
    con = duckdb.connect(DB_PATH)
    dataframes = {table: [] for table in VALID_TABLES}

    try:
        for table in VALID_TABLES:
            con.execute(f"DROP TABLE IF EXISTS {table}")
            print(f"Dropped table {table} (if existed)")

        # Append dfs per table
        for root, _, files in os.walk(RAW_DATA_PATH):
            for file in files:
                file_path = Path(root) / file
                try:
                    table_name, df = load_file_to_df(file_path)
                    dataframes[table_name].append(df)
                    print(f"Queued {file_path} for table {table_name} with {len(df)} rows")
                except Exception as e:
                    print(f"Skipping {file_path}: {e}")

        # Concatenate dfs per table
        for table_name, df_list in dataframes.items():
            if df_list:
                full_df = pd.concat(df_list, ignore_index=True)
                con.register("temp_df", full_df)
                con.execute(f"CREATE TABLE {table_name} AS SELECT * FROM temp_df")
                print(f"Created table {table_name} with {len(full_df)} rows")

    finally:
        con.close()
        print("Database connection closed")

if __name__ == "__main__":
    main()