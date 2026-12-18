# Projet final CI/CD — WebApp DevOps

## Objectif

Mettre en place une pipeline CI/CD permettant de gérer
automatiquement le cycle de vie d'une application Web.

## Technologies

- Python
- Flask
- Pytest
- Git
- GitHub Actions
- Terraform
- Azure
- Ansible
- Docker

## Endpoints

| Méthode | Endpoint | Description |
|---------|----------|-------------|
| GET | / | Page d'accueil |
| GET | /health | Etat de santé |
| POST | /api/average | Calcul de moyenne |

## Installation

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Lancement de l'application

```bash
python app.py
```

## Exécution des tests

```bash
python -m pytest -v
```

## Phases du projet

- [ ] Phase 1 : Intégration continue
- [ ] Phase 2 : Déploiement continu sur une VM
- [ ] Phase 3 : Conteneurisation et déploiement Docker
