import os
import psycopg
from dotenv import load_dotenv

load_dotenv(".env.local")

def get_db_connection():
    return psycopg.connect(os.environ["POSTGRES_URL"])