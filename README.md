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
