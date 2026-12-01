import sqlite3
from flask import Flask, render_template
from datetime import datetime

app = Flask(__name__)

# --- Database helper ---
def get_db_connection():
    conn = sqlite3.connect('farmer.db')
    conn.row_factory = sqlite3.Row
    return conn

# --- Routes ---
@app.route('/')
def index():
    conn = get_db_connection()

    tip = conn.execute(
        "SELECT * FROM tips ORDER BY RANDOM() LIMIT 1"
    ).fetchone()

    conn.close()

    current_date = datetime.now().strftime("%d %B %Y")

    return render_template(
        'index.html',
        tip=tip,
        current_date=current_date
    )

@app.route('/coffee')
def coffee():
    conn = get_db_connection()
    tips = conn.execute("SELECT * FROM tips WHERE category='coffee'").fetchall()
    conn.close() 
    return render_template('coffee.html', tips=tips)

@app.route('/maize')
def maize():
    conn = get_db_connection()
    tips = conn.execute("SELECT * FROM tips WHERE category='maize'").fetchall()
    conn.close()
    return render_template('maize.html', tips=tips)

@app.route('/wheat')
def wheat():
    conn = get_db_connection()
    tips = conn.execute("SELECT * FROM tips WHERE category='wheat'").fetchall()
    conn.close()
    return render_template('wheat.html', tips=tips)

@app.route('/animals')
def animals():
    conn = get_db_connection()
    tips = conn.execute("SELECT * FROM tips WHERE category='animals'").fetchall()
    conn.close()
    return render_template('animals.html', tips=tips)


if __name__ == '__main__':
    app.run(debug=True)
