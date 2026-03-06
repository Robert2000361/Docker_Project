
# 🚀 Task Manager – Dockerized Microservices Architecture

<img width="1024" height="1536" alt="Architecture Diagram" src="https://github.com/user-attachments/assets/134becf9-e0eb-4544-933e-166d2a1b401e" />

A **production-style Dockerized Task Manager API** built using a modern containerized backend architecture.

The project demonstrates how to build a **scalable backend system using Docker**, including reverse proxy, load balancing, caching, health checks, and HTTPS.

---

# 🏗 Architecture Overview

```
                Internet / Browser
                        │
                        │ HTTPS (8443)
                        ▼
                ┌─────────────────┐
                │      Nginx      │
                │ Reverse Proxy   │
                │ Load Balancer   │
                └────────┬────────┘
                         │
             ┌───────────┴───────────┐
             │                       │
      ┌──────────────┐      ┌──────────────┐
      │   Flask App1 │      │   Flask App2 │
      │   (Gunicorn) │      │   (Gunicorn) │
      └───────┬──────┘      └───────┬──────┘
              │                     │
              │                     │
        ┌─────▼─────┐        ┌─────▼─────┐
        │ PostgreSQL│        │   Redis   │
        │ Database  │        │   Cache   │
        └───────────┘        └───────────┘
```

---

# ✨ Features

- 🔁 Load Balancing between multiple Flask instances
- 🔒 HTTPS enabled using self‑signed SSL
- 🧠 Redis caching layer
- 🗄 PostgreSQL persistent database
- ❤️ Container Health Checks
- 🐳 Multi‑stage Docker builds
- 🔐 Non‑root container security
- 📦 Environment‑based configuration
- 🌐 Reverse Proxy using Nginx

---

# 📂 Project Structure

```
Docker_Project
│
├── conf/
│   └── nginx.conf
├── ssl/
│   ├── generate_ssl.sh
│   └── certs/
├── static/
│   └── style.css
├── flask_app.py
├── requirements.txt
├── init.sql
├── Dockerfile
├── docker-compose.yml
├── .env
├── .env.example
├── .dockerignore
└── README.md
```

---

# ⚙️ Technologies Used

| Technology | Purpose |
|-----------|--------|
| Flask | Web API |
| Gunicorn | WSGI Production Server |
| PostgreSQL | Primary Database |
| Redis | Cache Layer |
| Nginx | Reverse Proxy & Load Balancer |
| Docker | Containerization |
| Docker Compose | Multi‑container orchestration |

---

# ⚡ Prerequisites

Before running the project ensure you have:

- Docker
- Docker Compose
- Git

Check installation:

```bash
docker --version
docker compose version
```

---

# 🔧 Environment Configuration

Example `.env` file:

```env
POSTGRES_DB=taskmanager
POSTGRES_USER=taskuser
POSTGRES_PASSWORD=TaskSecret2024!

SECRET_KEY=task-manager-secret-key

NGINX_HTTP=8081
NGINX_HTTPS=8443
```

---

# 🔐 Generate SSL Certificates

```bash
cd ssl
./generate_ssl.sh
```

This generates:

```
server.crt
server.key
```

---

# 🐳 Running the Application

```bash
docker compose up -d --build
```

Verify services:

```bash
docker compose ps
```

Expected containers:

```
nginx
flask1
flask2
postgres
redis
```

---

# 🌐 Accessing the Application

Open:

```
https://localhost:8443
```

Because the SSL certificate is self‑signed your browser will show a warning.

Select:

```
Advanced → Proceed
```

---

# 🧪 API Testing

Health check:

```bash
curl -k https://localhost:8443/api/health
```

Example response:

```json
{
  "status": "healthy",
  "db": true,
  "redis": true,
  "worker": "flask1"
}
```

---

# 🔁 Load Balancing Test

```bash
for i in {1..5}; do
curl -k https://localhost:8443/api/health
echo
done
```

Expected result alternates between:

```
flask1
flask2
```

---

# 📝 Create Task

```bash
curl -k -X POST https://localhost:8443/api/tasks -H "Content-Type: application/json" -d '{"title":"Learn Docker","priority":"high"}'
```

---

# 📋 List Tasks

```bash
curl -k https://localhost:8443/api/tasks
```

---

# ❤️ Health Checks

```bash
curl http://localhost:8000/api/health
```

Docker automatically monitors container health.

---

# 🛠 Advanced Command Reference

## Docker Container Management

```bash
docker ps
```

```bash
docker ps -a
```

```bash
docker stop $(docker ps -q)
```

```bash
docker container prune
```

---

# ⚙ Docker Compose Commands

```bash
docker compose up -d
```

```bash
docker compose up -d --build
```

```bash
docker compose down
```

```bash
docker compose restart nginx
```

```bash
docker compose ps
```

---

# 📜 Viewing Logs

```bash
docker compose logs
```

```bash
docker compose logs -f
```

```bash
docker compose logs nginx
```

```bash
docker compose logs flask1
docker compose logs flask2
```

---

# 🌐 Docker Network Debugging

```bash
docker network ls
```

```bash
docker network inspect docker_project_default
```

```bash
docker compose exec flask1 ping postgres
```

---

# 💾 Docker Volume Management

```bash
docker volume ls
```

```bash
docker volume inspect pgdata
```

```bash
docker volume prune
```

---

# 📊 Container Monitoring

```bash
docker stats
```

---

# 🚦 Stress Testing

```bash
for i in {1..20}; do
curl -sk https://localhost:8443/api/health
echo
done
```

Advanced load test:

```bash
sudo apt install apache2-utils
```

```bash
ab -n 1000 -c 50 https://localhost:8443/api/health
```

---

# ⚡ Linux Process Management

```bash
cat /dev/zero > /dev/null &
```

```bash
ps -fp 15425
```

```bash
ps -fp 15425 > process_info.txt
```

```bash
sudo renice 12 -p 15425
```

```bash
echo "=== Niceness Verification ===" >> process_info.txt
ps -o pid,ni,cmd -p 15425 >> process_info.txt
```

---

# 🔍 Troubleshooting

```bash
docker compose ps
```

```bash
docker compose logs
```

```bash
docker compose logs nginx
```

```bash
sudo ss -ltnp
```

---

# 🧠 Learning Outcomes

This project demonstrates:

- Docker multi‑container architecture
- Reverse proxy design
- Load balancing concepts
- Secure container configuration
- Environment‑based deployment
- Microservices orchestration

---

# 🚀 Future Improvements

- Kubernetes deployment
- CI/CD pipeline
- Docker Hub publishing
- Prometheus monitoring
- ELK stack logging
- Horizontal scaling

---

# 📜 License

This project is for **educational and DevOps learning purposes**.

---

# 👨‍💻 Author

Developed as part of **Docker & DevOps hands‑on learning**.
