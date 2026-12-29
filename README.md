# infra-deploy-repo

Déploie `frontend`, `backend` et PostgreSQL avec Docker Compose.
`jenkins/Dockerfile` construit le serveur Jenkins du TP.

Credentials Jenkins : `dockerhub-creds` (username + token), `db-password` et `flask-secret-key` (Secret text).

Données de démonstration, une seule fois (**efface la base**) :

    docker exec backend python init_db.py

Application : http://localhost:3000
