
import pandas as pd
import mysql.connector
from getpass import getpass

csv_file = r"*csv file destination*"

# Connect to MySQL
conn = mysql.connector.connect(
    host="127.0.0.1",
    user="root",
    password=getpass("Enter MySQL password: "),
    database="*Database name*"
)

cursor = conn.cursor()

# Read CSV headers
columns = pd.read_csv(csv_file, nrows=0).columns.tolist()

# Create table with all columns as LONGTEXT
column_definitions = ", ".join(
    f"`{col}` LONGTEXT"
    for col in columns
)

cursor.execute("CREATE TABLE *table_name* (" + column_definitions + ")")

# Prepare insert query
column_names = ", ".join(f"`{col}`" for col in columns)
placeholders = ", ".join(["%s"] * len(columns))

insert_query = (
    f"INSERT INTO *table_name* ({column_names}) "
    f"VALUES ({placeholders})"
)

# Import in batches
total = 0

for chunk in pd.read_csv(csv_file, chunksize=2000):
    chunk = chunk.astype(object).where(pd.notna(chunk), None)

    cursor.executemany(
        insert_query,
        chunk.values.tolist()
    )

    conn.commit()
    total += len(chunk)

    print(f"Imported {total} rows")

print("IMPORT COMPLETED!")

cursor.close()
conn.close()
