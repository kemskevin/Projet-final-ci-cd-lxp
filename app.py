from flask import Flask, jsonify, request
from lib import average

app = Flask(__name__)
@app.route("/", methods=["GET"])
def home():
    return """
    <!DOCTYPE html>
    <html lang="fr">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">
        <title>WebApp DevOps - Version 3.0</title>

        <style>
            * {
                box-sizing: border-box;
            }

            body {
                margin: 0;
                padding: 40px 20px;
                background: #0f172a;
                color: #f8fafc;
                font-family: Arial, sans-serif;
                text-align: center;
            }

            .container {
                max-width: 1000px;
                margin: auto;
            }

            h1 {
                font-size: 38px;
            }

            .version {
                color: #38bdf8;
                font-size: 28px;
                font-weight: bold;
            }

            .status {
                display: inline-block;
                background: #14532d;
                color: #86efac;
                padding: 10px 20px;
                border-radius: 30px;
            }

            .grid {
                display: grid;
                grid-template-columns:
                    repeat(auto-fit, minmax(230px, 1fr));
                gap: 20px;
                margin-top: 40px;
            }

            .card {
                background: #1e293b;
                border: 1px solid #334155;
                border-radius: 12px;
                padding: 25px;
            }

            .card h2 {
                color: #38bdf8;
                font-size: 20px;
            }

            .card p {
                color: #94a3b8;
            }

            footer {
                margin-top: 40px;
                color: #64748b;
            }
        </style>
    </head>

    <body>
        <div class="container">

            <span class="status">
                Environnement de production
            </span>

            <h1>Bienvenue sur notre Application Web DevOps !</h1>

            <p class="version">Version 3.0</p>

            <p>
                Application conteneurisee et deployee
                automatiquement avec GitHub Actions.
            </p>

            <div class="grid">

                <div class="card">
                    <h2>GitHub Actions</h2>
                    <p>Integration et deploiement continus</p>
                </div>

                <div class="card">
                    <h2>Microsoft Azure</h2>
                    <p>Infrastructure Cloud</p>
                </div>

                <div class="card">
                    <h2>Docker</h2>
                    <p>Conteneurisation de l'application</p>
                </div>

                <div class="card">
                    <h2>Ansible</h2>
                    <p>Automatisation du deploiement</p>
                </div>

                <div class="card">
                    <h2>Terraform</h2>
                    <p>Infrastructure as Code</p>
                </div>

                <div class="card">
                    <h2>Pytest</h2>
                    <p>Tests unitaires et d'integration</p>
                </div>

            </div>

            <footer>
                Projet final - DevOps & CI/CD
            </footer>

        </div>
    </body>
    </html>
    """
@app.route("/health", methods=["GET"])
def health():
    return jsonify({"status": "ok"}), 200


@app.route("/api/average", methods=["POST"])
def calculate_average():
    data = request.get_json(silent=True)

    if not isinstance(data, dict):
        return jsonify({"error": "Donnees JSON invalides"}), 400

    values = data.get("values")

    if not isinstance(values, list) or not values:
        return jsonify({"error": "Une liste non vide est obligatoire"}), 400

    if not all(type(value) in (int, float) for value in values):
        return jsonify({"error": "Les valeurs doivent etre numeriques"}), 400

    result = average(values)

    return jsonify({"average": result}), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)