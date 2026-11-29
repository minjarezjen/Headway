from flask import Flask
from db import get_db_connection

app = Flask(__name__)

#HOMEPAGE
@app.route("/") 
def home():
    return "Welcome to Headway!"

#TEST DATABASE CONNECTION PAGE
@app.route("/test-db")
def test_db():
    with get_db_connection() as conn:
        with conn.cursor() as cursor:
            cursor.execute("SELECT current_database();")
            result = cursor.fetchone()

    return f"Successfully connected to: {result[0]}"

if __name__ == "__main__":
    app.run(debug=True)