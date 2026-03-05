# 🚀 Task Manager – Dockerized Microservices Architecture
<img width="1024" height="1536" alt="image" src="https://github.com/user-attachments/assets/134becf9-e0eb-4544-933e-166d2a1b401e" />


A production-style Dockerized Task Manager API built using:

Flask

PostgreSQL

Redis

Nginx (Reverse Proxy + Load Balancer)

Docker Compose

The project demonstrates how to build a scalable containerized backend system with load balancing, caching, health checks, and HTTPS.

🏗 Architecture Overview

The application is composed of multiple services running inside a Docker environment.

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
✨ Features

🔁 Load Balancing between multiple Flask instances

🔒 HTTPS enabled using self-signed SSL

🧠 Redis caching layer

🗄 PostgreSQL persistent database

❤️ Container Health Checks

🐳 Multi-stage Docker builds

🔐 Non-root container security

📦 Environment-based configuration

🌐 Reverse Proxy using Nginx

📂 Project Structure
Docker_Project
│
├── conf/
│   └── nginx.conf
│
├── ssl/
│   ├── generate_ssl.sh
│   └── certs/
│
├── static/
│   └── style.css
│
├── flask_app.py
├── requirements.txt
├── init.sql
│
├── Dockerfile
├── docker-compose.yml
│
├── .env
├── .env.example
├── .dockerignore
│
└── README.md
⚙️ Technologies Used
Technology	Purpose
Flask	Web API
Gunicorn	WSGI Production Server
PostgreSQL	Primary Database
Redis	Cache Layer
Nginx	Reverse Proxy & Load Balancer
Docker	Containerization
Docker Compose	Multi-container orchestration
⚡ Prerequisites

Before running the project ensure you have:

Docker
Docker Compose
Git

Check installation:

docker --version
docker compose version
🔧 Environment Configuration

The project uses an .env file.

Example:

POSTGRES_DB=taskmanager
POSTGRES_USER=taskuser
POSTGRES_PASSWORD=TaskSecret2024!

SECRET_KEY=task-manager-secret-key

NGINX_HTTP=8081
NGINX_HTTPS=8443
🔐 Generate SSL Certificates

Run the following command:

cd ssl
./generate_ssl.sh

This generates:

server.crt
server.key
🐳 Running the Application

Build and start all containers:

docker compose up -d --build

Verify services:

docker compose ps

Expected services:

nginx
flask1
flask2
postgres
redis
🌐 Accessing the Application

Open your browser:

https://localhost:8443

You will see a browser warning because the certificate is self-signed.

Click:

Advanced → Proceed
🧪 API Testing
Health Check
GET /api/health

Example:

curl -k https://localhost:8443/api/health

Response:

{
  "status": "healthy",
  "db": true,
  "redis": true,
  "worker": "flask1"
}
🔁 Load Balancing Test

Run multiple requests:

for i in {1..5}; do
curl -k https://localhost:8443/api/health
echo
done

You should see responses alternating between:

flask1
flask2
📝 Create Task
curl -k -X POST https://localhost:8443/api/tasks \
-H "Content-Type: application/json" \
-d '{"title":"Learn Docker","priority":"high"}'
📋 List Tasks
GET /api/tasks
curl -k https://localhost:8443/api/tasks
❤️ Health Checks

Each container includes health checks.

Example:

curl http://localhost:8000/api/health

Docker automatically monitors container health.

🔍 Troubleshooting
Check running containers
docker compose ps
View logs
docker compose logs
Check specific service
docker compose logs nginx
Check ports
sudo ss -ltnp
🧠 Learning Outcomes

This project demonstrates:

Docker multi-container architecture

Reverse proxy design

Load balancing concepts

Secure container configuration

Environment-based deployment

Microservices orchestration

🚀 Future Improvements

Potential enhancements:

Kubernetes deployment

CI/CD pipeline

Docker Hub image publishing

Monitoring with Prometheus

Logging with ELK stack

Rate limiting improvements

Horizontal scaling

📜 License

This project is for educational and DevOps learning purposes.

👨‍💻 Author

Developed as part of Docker & DevOps hands-on learning.
