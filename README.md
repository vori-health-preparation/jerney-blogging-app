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

You need database secrets as [Sealed Secrets](http://localhost:1313/blog/sealed-secrets-in-kubernetes/#controller):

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
git clone --depth 1 https://github.com/vori-health-preparation/jerney-blogging-app.git
cd jerney-blogging-app/k8s/EKS/helm/jerney
helm upgrade --install jerney . --values values.yaml --set target_cluster.eks=false --set pvc.storageClassName=standard --set database.password="$ENCRYPTED_DB_PASSWORD" -n jerney --create-namespace
```

If you are using ArgoCD, you need to provide the following YAML map for values:
```yaml
database:
  password: "AgBvA0IMcFTWygJeUGalBQ1odoIR/IxgI/Y0F7BbuORB8abYLrjKY5zx0PM89bWP4Nzf1s27HoCQwKvPkhodHknDJxga63ujfW9ZsPJzztgjgN4by6sqVGXVbSVcFgqHrLEu93QSDpqCBiWiSoUWue6k2PqPXUUhWhTJPErQAS14wxmZ4TgurHs0OH5WlDJjxMLxFOD2w8aPLTk/TLEhH6meSqOOk4qtd8+e3Yx3XImvIM6Jz9LJ9tHs1g1JhT5X04wWpFl3KlCQo2oK0oBeyGhX/ZHgZzahkwg6arjuq+H6FTCN+6Rm0760sm2ohlWYcXMajAPPzd++uEZi6aG+TvJ2wbRYcOKRHffyaJPrtpNbF+BMibJzh908n0knmF7Ui5o3CQguGrNFIrRQLrH3mKa51gmb++VoV4zkQdKg0q7OCh5ue4+i3cLsWVSc6MOb/BlEg7WTdpz/iqLIxWP1qbMJLEury9cbJpxcREY6uy0UAA7S6zgQxcyUGtrvLJCkD4N2502x+IkJ8aG1QCC7O2H4oS9g8qyB/hoPwS68XOd5uKwiBTNqT46xXqeGTw2pnpfn0ZaGLW9o+USI3rj/8ep0zSeTh4guStWcnbH4DwFXOB3ym4SoVt/7KT3n8cWyi+GiGB2rdrEEAZV1YEVZ0rVl+q7mWhG9ndoobHt+rok2jJSnefbJ+3+NBMJOFZH3tJ1ZheqRGDPxteDaYrBPUO/DMLx4woixWTYN/xcg2z59G1R4pCTLZwvXCJWOHw0Y2cTuA9qP"
target_cluster:
  eks: false
pvc:
  storageClassName: standard
```

For example, This can be the minimal **Application manifest** to deploy Jerney using ArgoCD in `kind` cluster:
```yaml
project: default
source:
  repoURL: https://github.com/vori-health-preparation/jerney-blogging-app/
  path: k8s/EKS/helm/jerney
  targetRevision: HEAD
  helm:
    values: |
      database:
        password: "AgBvA0IMcFTWygJeUGalBQ1odoIR/IxgI/Y0F7BbuORB8abYLrjKY5zx0PM89bWP4Nzf1s27HoCQwKvPkhodHknDJxga63ujfW9ZsPJzztgjgN4by6sqVGXVbSVcFgqHrLEu93QSDpqCBiWiSoUWue6k2PqPXUUhWhTJPErQAS14wxmZ4TgurHs0OH5WlDJjxMLxFOD2w8aPLTk/TLEhH6meSqOOk4qtd8+e3Yx3XImvIM6Jz9LJ9tHs1g1JhT5X04wWpFl3KlCQo2oK0oBeyGhX/ZHgZzahkwg6arjuq+H6FTCN+6Rm0760sm2ohlWYcXMajAPPzd++uEZi6aG+TvJ2wbRYcOKRHffyaJPrtpNbF+BMibJzh908n0knmF7Ui5o3CQguGrNFIrRQLrH3mKa51gmb++VoV4zkQdKg0q7OCh5ue4+i3cLsWVSc6MOb/BlEg7WTdpz/iqLIxWP1qbMJLEury9cbJpxcREY6uy0UAA7S6zgQxcyUGtrvLJCkD4N2502x+IkJ8aG1QCC7O2H4oS9g8qyB/hoPwS68XOd5uKwiBTNqT46xXqeGTw2pnpfn0ZaGLW9o+USI3rj/8ep0zSeTh4guStWcnbH4DwFXOB3ym4SoVt/7KT3n8cWyi+GiGB2rdrEEAZV1YEVZ0rVl+q7mWhG9ndoobHt+rok2jJSnefbJ+3+NBMJOFZH3tJ1ZheqRGDPxteDaYrBPUO/DMLx4woixWTYN/xcg2z59G1R4pCTLZwvXCJWOHw0Y2cTuA9qP"
      target_cluster:
        eks: false
      pvc:
        storageClassName: standard
destination:
  server: https://kubernetes.default.svc
  namespace: jerney
syncPolicy:
  automated:
    prune: false
    selfHeal: true
    enabled: true
```

> [!NOTE]
> The `database.password` is the value of `$ENCRYPTED_DB_PASSWORD` which differs per cluster and namespace. This means you need to generate password each time you install in new cluster.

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

In order to update later when new image is published, you can:
```bash
cd jerney-blogging-app/k8s/EKS/helm/jerney
git pull
FRONTEND_TAG=$(yq -r .frontend.tag values.yaml)
BACKEND_TAG=$(yq -r .backend.tag values.yaml)
helm upgrade jerney . --reuse-values --set frontend.tag=$FRONTEND_TAG --set backend.tag=$BACKEND_TAG -n jerney
```

---

## Deploy in production `EKS` cluster

Everything is similar to `kind` deployment except this time you only provide `database.password` as additional values along with `values.yaml`:
```
helm upgrade --install jerney . --values values.yaml --set database.password="$ENCRYPTED_DB_PASSWORD" -n jerney --create-namespace
```

If using ArgoCD, just provide `database.password` as HELM parameter in the UI while the manifest is equivalent to:
```yaml
project: default
source:
  repoURL: https://github.com/vori-health-preparation/jerney-blogging-app/
  path: k8s/EKS/helm/jerney
  targetRevision: HEAD
  helm:
    parameters:
      - name: database.password
        value: AgBwPSUqP5bulgozy9AOuTTiIcsDOiav85Yv/4McPEJotEB9+zHukbC7FD34ts4upg4Wbz3rGk6G9Ih8+J0LqXtdPQvYzo+Q5PaLAeo3b+uB19eArH+1MviF4OzNJjkw0Qf/NZngvC3iDQsyjjK/Hh+CsY6X6O6CXEmO+z2wuj26Iv9l5pdDYNm+2oaOWRCjMcVajcvY5nW5d5jaDe1oceAeeypWW3oH6CILTXfIhZNTzUdBLkwgiB5r+ZTqBYkcA6fqB1V2Ek/BgIvZaDjETkp1i2N4hnU1E6oHLFhmOSIKDMlJ/VdZIJ+ThTW4bbxgo8RCmySMWJ9F9/PFLk45IkeG7Pt6rMDDgHrlC0igikvfibKChVDumHC05NoVK7k0asRF09G8y9UvOD6u7cq6rioJbyxYiaFh5W8H8X8kKvv4irBCTRgC2TDiptEDDojXFWb3sevp5EJphrF8XOtvp+nqSodB3M2Yg+urg9y4N/frlsjOA8lAEemRMEW9vEij955IfkQbdtLOQF+N2xjZ+rxhMVVFd2C4nrHNgmd5evtsfKYFS66YogrR6itD24pJ9AFsxzSIktvZk6/G2du3UdL1PdRXHcrDVFEzJ2iQtYWPQ6Eb/mV5MOLCs3Jw4Do3ne0QwH9e7xLH4tqaGrafeKFzA3lCjEjRmAKqh9asNdmIFRz9bYXOFHNWH+81cIQ6EufnIlhej3lwujA85y+xq8BbY893NW9yFTYa4Tbr+zOqvskolOcPlJkCN2NQK0vhelEMTlWf
destination:
  server: https://kubernetes.default.svc
  namespace: jerney
syncPolicy:
  automated:
    prune: false
    selfHeal: true
    enabled: true
```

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
