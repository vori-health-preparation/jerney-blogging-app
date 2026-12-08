# Jerney Blogging App Documentation

# 🛤️ Jerney — Blog Platform

A Gen-Z vibe blog platform built with a 3-tier architecture — React frontend, Node.js backend, and PostgreSQL database.

---

## ✨ Features

- 📝 Create blog posts with emoji vibes
- ✏️ Edit your existing posts
- 🗑️ Delete posts you're not feeling anymore
- 💬 Comment on posts
- 🎨 Gen-Z dark UI with glassmorphism and gradients

## 🏗️ Architecture

```
┌──────────────┐     ┌──────────────┐     ┌──────────────┐
│   Frontend   │────▶│   Backend    │────▶│  PostgreSQL   │
│   (React +   │◀────│  (Node.js +  │◀────│              │
│    Nginx)    │     │   Express)   │     │              │
│   Port 80    │     │  Port 5000   │     │  Port 5432   │
└──────────────┘     └──────────────┘     └──────────────┘
```

## 📁 Project Structure

```
Jerney/
├── frontend/                # React (Vite) frontend
│   ├── src/                 # React components & pages
│   ├── nginx.conf           # Nginx config for serving the app
│   └── package.json
├── backend/                 # Node.js Express API
│   ├── src/                 # Routes, DB connection
│   └── package.json
└── README.md
```

---

## 🧑‍💻 Local Development

### Prerequisites

- Node.js 20+
- PostgreSQL 16+

### PostgreSQL

Using Docker:

```bash
docker container run --detach \
  --name jerney-database \
  --env POSTGRES_DB=jerney_db \
  --env POSTGRES_USER=jerney_user \
  --env POSTGRES_PASSWORD=topsecretpassword \
  --volume jerney-data:/var/lib/postgresql \
  --publish 127.0.0.1:5432:5432 \
  postgres:18
```

Alternatively, you can install PostgreSQL directly on your OS and create the above user with password, database and grant permissions. This is not recommended as it requires additional setup for local development but you can:

Install:

```bash
sudo apt install postgresql
sudo systemctl start postgresql
```

Connect:

```bash
sudo -u postgres psql
```

Grant permissions inside `psql` prompt:

```sql
CREATE DATABASE jerney_db;
CREATE ROLE jerney_user LOGIN PASSWORD 'topsecretpassword';
GRANT ALL PRIVILEGES ON DATABASE jerney_db TO jerney_user;
\q
```

### Backend

```bash
cd backend
npm install

# Create a .env file (or export these variables)
cat > .env << 'EOF'
DB_PORT=5432
DB_HOST=localhost
DB_NAME=jerney_db
DB_USER=jerney_user
DB_PASSWORD=topsecretpassword
PORT=5000
EOF

npm start
```

### Frontend

```bash
cd frontend
npm install
npm run dev
```


> It is expected to have vulnerable packages to show the purpose of security audit and scanning.


The Vite dev server starts on `<http://localhost:3000`\> and proxies `/api` requests to the backend at `<http://localhost:5000`.\>

---

## Docker Compose Deployment

You can run the jerney application using `docker compose` as it is multi container application, `docker compose` suites the need.

Export required envs for `docker compose`:
```bash
export DB_PORT=5432
export DB_NAME=jerney_db
export DB_USER=jerney_user
export DB_PASSWORD=topsecretpassword
export BACKEND_PORT=5000 # port to run backend app on inside the container
export PUBLISH_FRONTEND_PORT=8080 # port to publish your application (port mapping)
```
Download `docker-compose.yml` and start the application in detached mode:
```bash
curl -fsSO https://raw.githubusercontent.com/vori-health-preparation/jerney-blogging-app/main/docker-compose.yml
docker compose up -d
```

---

## Deploy in `kind` cluster (local testing)

need database secrets

```bash
# generate strong password for database
DB_PASSWORD=$(openssl rand -hex 26 | tee password.txt) # save this in your password/secret manager, not txt for long term passwords
echo -n "$DB_PASSWORD" | kubectl create secret generic jerney-database-secret --dry-run=client --namespace jerney --from-file=db_password=/dev/stdin -o yaml > db-secret.yaml
kubeseal -f db-secret.yaml -w sealed-db-secret.yaml
# get encrypted password
ENCRYPTED_DB_PASSWORD=$(cat sealed-db-secret.yaml | yq --raw-output '.spec.encryptedData.db_password')
```

Using `helm`:
```bash
cd /tmp
git clone https://github.com/vori-health-preparation/jerney-blogging-app.git
cd jerney-blogging-app/k8s/EKS/helm/jerney
helm upgrade --install jerney . --values values.yaml --set target_cluster.eks=false --set pvc.storageClassName=standard --set database.password="$ENCRYPTED_DB_PASSWORD" -n jerney --create-namespace
```

```bash
kubectl -n jerney get svc
```

```
NAME              TYPE        CLUSTER-IP      EXTERNAL-IP   PORT(S)        AGE
jerney-backend    ClusterIP   10.96.29.128    <none>        5000/TCP       8s
jerney-database   ClusterIP   10.96.149.168   <none>        5432/TCP       8s
jerney-frontend   NodePort    10.96.73.67     <none>        80:30700/TCP   8s
```

Expose the application in desired port, for example `8080`:
```bash
kubectl -n jerney port-forward svc/jerney-frontend 8080:80
```

Now you are ready to access the jerney application at `localhost:8080`.

---

## Deploy in EKS cluster (production)



---

## 📡 API Endpoints

| Method | Endpoint | Description |
| --- | --- | --- |
| GET | `/api/health` | Health check |
| GET | `/api/posts` | Get all posts |
| GET | `/api/posts/:id` | Get single post with comments |
| POST | `/api/posts` | Create a new post |
| PUT | `/api/posts/:id` | Update a post |
| DELETE | `/api/posts/:id` | Delete a post |
| GET | `/api/comments/post/:postId` | Get comments for a post |
| POST | `/api/comments` | Create a comment |
| DELETE | `/api/comments/:id` | Delete a comment |

---

Built with 💜 by the Jerney team. No cap, this blog platform hits different. 🛤️
