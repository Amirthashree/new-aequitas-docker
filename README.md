# AEQUITAS

AEQUITAS is a smart logistics, package allocation, and driver management application.

## Technology

- Backend: Python Flask
- Frontend: HTML, CSS, JavaScript
- Database: MongoDB (existing external database)
- Geographic data: Chennai OpenStreetMap walking network (`backend/models/chennai_walk.graphml`)
- Containerization: Docker / Docker Compose

## Main source modules

| File | Responsibility |
|---|---|
| `backend/app.py` | Flask application, API routes, frontend serving, health endpoint |
| `backend/db.py` | MongoDB client and `aequitas` database selection |
| `backend/cluster.py` | Geographic package clustering and walking-network graph use |
| `backend/scoring.py` | Cluster/package difficulty scoring |
| `backend/balancer.py` | Allocation balancing |
| `backend/capacity.py` | Driver capacity calculation |
| `backend/pipeline.py` | Allocation pipeline |
| `backend/*_routes.py` | Authentication, driver, admin, tracking and package API routes |

The source implements a weighted scoring/allocation workflow. This documentation does not describe it as a trained prediction model.

## Run with Docker

See [DOCKER-SETUP.md](DOCKER-SETUP.md) for the beginner-friendly Windows instructions.

Short version:

1. Copy `.env.example` to `backend/.env`.
2. Set the existing MongoDB connection string and a new `ADMIN_SECRET_KEY`.
3. Start Docker Desktop.
4. From this folder run:

```powershell
docker compose up --build
```

Open http://localhost:5000/ .

## Important configuration

`backend/db.py` reads `MONGO_URI` and connects to the `aequitas` database. The Compose configuration does not create or migrate a MongoDB database. It uses the existing external MongoDB service.

The original `backend/requirements.txt` was UTF-16 LE. The integrated copy is UTF-8 with the same pinned package lines.

Do not commit `backend/.env`. The final ZIP intentionally excludes the original environment file and all credential values.

## Validation status

The source files and Docker configuration were inspected and packaged. Docker image build, container startup, live MongoDB connectivity, and end-to-end browser workflows require a running Docker engine and the user's MongoDB credentials. They are not claimed as passed by this package-generation process.
