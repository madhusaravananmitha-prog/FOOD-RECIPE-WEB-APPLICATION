from flask import Flask, render_template, request, jsonify, redirect, url_for, flash, session
import pymysql
import pymysql.cursors
from functools import wraps

app = Flask(__name__)
app.secret_key = "flavorbase_secret_key_2024"

# ─── DB CONFIG ───────────────────────────────────────────────
DB_CONFIG = {
    "host": "localhost",
    "user": "root",
    "password": "1234",   # ← change this
    "database": "flavorbase",
    "charset": "utf8mb4",
    "cursorclass": pymysql.cursors.DictCursor
}

def get_db():
    return pymysql.connect(**DB_CONFIG)

# ─── ROUTES ──────────────────────────────────────────────────

@app.route("/")
def index():
    db = get_db()
    try:
        with db.cursor() as cur:
            cur.execute("SELECT * FROM recipes ORDER BY rating DESC LIMIT 8")
            recipes = cur.fetchall()
            cur.execute("SELECT name, COUNT(*) as count FROM recipes GROUP BY name LIMIT 1")
            cur.execute(
                "SELECT cuisine, COUNT(*) as count FROM recipes GROUP BY cuisine ORDER BY count DESC LIMIT 6"
            )
            cuisines = cur.fetchall()
            cur.execute("SELECT COUNT(*) as total FROM recipes")
            total = cur.fetchone()["total"]
        return render_template("index.html", recipes=recipes, cuisines=cuisines, total=total)
    finally:
        db.close()


@app.route("/search")
def search():
    q = request.args.get("q", "").strip()
    category = request.args.get("category", "All")
    db = get_db()
    try:
        with db.cursor() as cur:
            base = "SELECT * FROM recipes WHERE 1=1"
            params = []
            if q:
                base += " AND (name LIKE %s OR ingredients LIKE %s OR cuisine LIKE %s)"
                params += [f"%{q}%", f"%{q}%", f"%{q}%"]
            if category and category != "All":
                base += " AND category = %s"
                params.append(category)
            base += " ORDER BY rating DESC"
            cur.execute(base, params)
            recipes = cur.fetchall()
            cur.execute(
                "SELECT cuisine, COUNT(*) as count FROM recipes GROUP BY cuisine ORDER BY count DESC LIMIT 6"
            )
            cuisines = cur.fetchall()
            cur.execute("SELECT COUNT(*) as total FROM recipes")
            total = cur.fetchone()["total"]
        return render_template(
            "index.html",
            recipes=recipes,
            cuisines=cuisines,
            total=total,
            query=q,
            active_category=category,
        )
    finally:
        db.close()


@app.route("/recipe/<int:recipe_id>")
def recipe_detail(recipe_id):
    db = get_db()
    try:
        with db.cursor() as cur:
            cur.execute("SELECT * FROM recipes WHERE id = %s", (recipe_id,))
            recipe = cur.fetchone()
            if not recipe:
                flash("Recipe not found!", "error")
                return redirect(url_for("index"))
            cur.execute(
                "SELECT * FROM recipes WHERE cuisine = %s AND id != %s LIMIT 3",
                (recipe["cuisine"], recipe_id),
            )
            related = cur.fetchall()
        return render_template("detail.html", recipe=recipe, related=related)
    finally:
        db.close()


@app.route("/add", methods=["GET", "POST"])
def add_recipe():
    if request.method == "POST":
        data = request.form
        db = get_db()
        try:
            with db.cursor() as cur:
                cur.execute(
                    """INSERT INTO recipes
                       (name, cuisine, category, cook_time, servings, ingredients, instructions, rating, emoji)
                       VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s)""",
                    (
                        data["name"], data["cuisine"], data["category"],
                        int(data["cook_time"]), int(data["servings"]),
                        data["ingredients"], data["instructions"],
                        float(data.get("rating", 4.0)), data.get("emoji", "🍽️"),
                    ),
                )
            db.commit()
            flash("Recipe added successfully! 🎉", "success")
            return redirect(url_for("index"))
        except Exception as e:
            db.rollback()
            flash(f"Error: {str(e)}", "error")
        finally:
            db.close()
    return render_template("add.html")


@app.route("/delete/<int:recipe_id>", methods=["POST"])
def delete_recipe(recipe_id):
    db = get_db()
    try:
        with db.cursor() as cur:
            cur.execute("DELETE FROM recipes WHERE id = %s", (recipe_id,))
        db.commit()
        flash("Recipe deleted.", "success")
    except Exception as e:
        db.rollback()
        flash(f"Error: {str(e)}", "error")
    finally:
        db.close()
    return redirect(url_for("index"))


# ─── API ENDPOINTS (JSON) ────────────────────────────────────

@app.route("/api/recipes")
def api_recipes():
    db = get_db()
    try:
        with db.cursor() as cur:
            cur.execute("SELECT * FROM recipes ORDER BY rating DESC")
            recipes = cur.fetchall()
        return jsonify({"status": "ok", "count": len(recipes), "recipes": recipes})
    finally:
        db.close()


@app.route("/api/recipes/<int:recipe_id>")
def api_recipe(recipe_id):
    db = get_db()
    try:
        with db.cursor() as cur:
            cur.execute("SELECT * FROM recipes WHERE id = %s", (recipe_id,))
            recipe = cur.fetchone()
        if not recipe:
            return jsonify({"status": "error", "message": "Not found"}), 404
        return jsonify({"status": "ok", "recipe": recipe})
    finally:
        db.close()


@app.route("/api/stats")
def api_stats():
    db = get_db()
    try:
        with db.cursor() as cur:
            cur.execute("SELECT COUNT(*) as total FROM recipes")
            total = cur.fetchone()["total"]
            cur.execute("SELECT COUNT(DISTINCT cuisine) as cuisines FROM recipes")
            cuisines = cur.fetchone()["cuisines"]
            cur.execute("SELECT AVG(rating) as avg_rating FROM recipes")
            avg_rating = round(cur.fetchone()["avg_rating"] or 0, 1)
        return jsonify({"total_recipes": total, "cuisines": cuisines, "avg_rating": avg_rating})
    finally:
        db.close()


if __name__ == "__main__":
    app.run(debug=True)
