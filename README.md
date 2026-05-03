# 🍽️ FlavorBase — Food Recipe Web Application

**Tech Stack:** HTML · CSS · JavaScript · Python (Flask) · MySQL (PyMySQL)

---

## 📁 Project Structure

```
flavorbase/
├── app.py                  ← Flask backend (routes + PyMySQL)
├── schema.sql              ← MySQL database schema + seed data
├── requirements.txt        ← Python dependencies
├── templates/
│   ├── base.html           ← Shared navbar, footer, flash messages
│   ├── index.html          ← Browse / search page
│   ├── detail.html         ← Single recipe view
│   └── add.html            ← Add new recipe form
└── static/
    ├── css/style.css       ← All styles (Playfair Display + DM Sans)
    └── js/main.js          ← Search debounce, emoji picker, live stats
```

---

## ⚙️ Setup & Run Instructions

### Step 1 — Install Python dependencies

```bash
pip install -r requirements.txt
```

This installs:
- **Flask 3.0.3** — web framework
- **PyMySQL 1.1.1** — pure-Python MySQL connector (no MySQL C client needed)

---

### Step 2 — Set up MySQL database

Make sure MySQL is running, then run the schema file:

```bash
mysql -u root -p < schema.sql
```

This will:
1. Create the `flavorbase` database
2. Create the `recipes` table
3. Insert 12 sample recipes

---

### Step 3 — Configure database credentials in app.py

Open `app.py` and update the `DB_CONFIG` block:

```python
DB_CONFIG = {
    "host":     "localhost",
    "user":     "root",
    "password": "your_password",   # ← set your MySQL root password here
    "database": "flavorbase",
    "charset":  "utf8mb4",
    "cursorclass": pymysql.cursors.DictCursor
}
```

---

### Step 4 — Run the Flask app

```bash
python app.py
```

Visit: **http://127.0.0.1:5000**

---

## 🔗 Pages & Features

| URL | Description |
|-----|-------------|
| `/` | Browse all recipes with search bar and filters |
| `/search?q=chicken` | Search by name / ingredient / cuisine |
| `/search?category=Dinner` | Filter by meal category |
| `/recipe/<id>` | Full recipe detail — ingredients + step-by-step |
| `/add` | Form to add a new recipe (saved to MySQL) |
| `/delete/<id>` | POST to delete a recipe |

### JSON API Endpoints

| URL | Description |
|-----|-------------|
| `/api/recipes` | All recipes as JSON |
| `/api/recipes/<id>` | Single recipe as JSON |
| `/api/stats` | Total count, cuisines, avg rating |

---

## 🛠️ Tech Details

### PyMySQL Usage (not MySQLdb)

```python
import pymysql
import pymysql.cursors

conn = pymysql.connect(
    host="localhost",
    user="root",
    password="your_password",
    database="flavorbase",
    charset="utf8mb4",
    cursorclass=pymysql.cursors.DictCursor   # rows returned as dicts
)

with conn.cursor() as cur:
    cur.execute("SELECT * FROM recipes WHERE cuisine = %s", ("Indian",))
    results = cur.fetchall()
conn.close()
```

### Flask Route Pattern

```python
@app.route("/search")
def search():
    q = request.args.get("q", "")
    # query MySQL, return rendered template
    return render_template("index.html", recipes=recipes)
```

### Jinja2 Template Usage

```html
{% for r in recipes %}
  <a href="{{ url_for('recipe_detail', recipe_id=r.id) }}">{{ r.name }}</a>
{% endfor %}
```

---

## 🌱 Extending the Project

- Add user login with `Flask-Login` and a `users` table
- Add image upload (store path in DB, serve from `static/images/`)
- Add a `favourites` table linked to users
- Deploy to Heroku / Railway with a remote MySQL instance
- Replace the plain MySQL with Flask-SQLAlchemy ORM

---

## 📦 Dependencies

```
Flask==3.0.3
PyMySQL==1.1.1
```

No `mysqlclient` or `MySQLdb` — PyMySQL is 100% pure Python.
