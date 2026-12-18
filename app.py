from flask import Flask, jsonify, request
from lib import average

app = Flask(__name__)


@app.route("/", methods=["GET"])
def home():
    return """
    <h1>Bienvenue sur notre Application Web DevOps !</h1>
    <h2>Version 2.0</h2>
    <p>Application deployee automatiquement avec GitHub Actions.</p>
    <p>Infrastructure : Microsoft Azure</p>
    <p>Deploiement : Ansible + Gunicorn</p>
    """


@app.route("/health", methods=["GET"])
def health():
    return jsonify({
        "status": "ok"
    }), 200


@app.route("/api/average", methods=["POST"])
def calculate_average():
    data = request.get_json(silent=True)

    if not isinstance(data, dict):
        return jsonify({
            "error": "Donnees JSON invalides"
        }), 400

    values = data.get("values")

    if not isinstance(values, list) or not values:
        return jsonify({
            "error": "Une liste non vide est obligatoire"
        }), 400

    if not all(type(value) in (int, float) for value in values):
        return jsonify({
            "error": "Les valeurs doivent etre numeriques"
        }), 400

    result = average(values)

    return jsonify({
        "average": result
    }), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8085)