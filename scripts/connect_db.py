import os
import psycopg2
from dotenv import load_dotenv

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

load_dotenv(os.path.join(BASE_DIR, ".env"), override=True)

# Database configuration
DB_CONFIG = {
    "dbname": os.getenv("DB_NAME"),
    "user": os.getenv("DB_USER"),
    "password": os.getenv("DB_PASSWORD"),
    "host": os.getenv("DB_HOST"),
    "port": os.getenv("DB_PORT")
}

try:
    # Connect to PostgreSQL
    connection = psycopg2.connect(**DB_CONFIG)

    print("Successfully connected to PostgreSQL!")

    # Create a cursor
    cursor = connection.cursor()

    # Test the connection
    cursor.execute("SELECT current_database(), current_user;")

    result = cursor.fetchone()

    print("Database:", result[0])
    print("User:", result[1])

    # Test access to the documents table
    cursor.execute("""
        SELECT COUNT(*)
        FROM documents
        WHERE deleted_at IS NULL;
    """)

    document_count = cursor.fetchone()[0]

    print("Active documents:", document_count)

except psycopg2.Error as error:
    print("Database connection error:", error)

finally:
    if 'cursor' in locals() and cursor:
        cursor.close()

    if 'connection' in locals() and connection:
        connection.close()
        print("Database connection closed.")
