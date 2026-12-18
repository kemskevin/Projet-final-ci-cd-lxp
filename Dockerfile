
# Image de base Python
FROM python:3.12-slim

# Informations sur l'image
LABEL maintainer="Kevin"
LABEL description="WebApp DevOps - Projet final CI/CD"
LABEL org.opencontainers.image.source="https://github.com/kemskevin/Projet-final-ci-cd-lxp"
LABEL org.opencontainers.image.description="WebApp DevOps - Projet final CI/CD"
LABEL org.opencontainers.image.version="3.0"

# Variables d'environnement Python
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Repertoire de travail
WORKDIR /app

# Copier les dependances
COPY requirements.txt .

# Installer les dependances Python
RUN pip install --no-cache-dir -r requirements.txt

# Creer un utilisateur non-root
RUN groupadd --system appgroup \
    && useradd --system --gid appgroup appuser

# Copier le code source
COPY --chown=appuser:appgroup app.py lib.py ./

# Utiliser un utilisateur non-root
USER appuser

# Port de l'application
EXPOSE 8080

# Verification de l'etat de l'application
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/health', timeout=3)" || exit 1

# Demarrer l'application avec Gunicorn
CMD ["gunicorn", "--workers", "1", "--bind", "0.0.0.0:8080", "--access-logfile", "-", "--error-logfile", "-", "app:app"]
