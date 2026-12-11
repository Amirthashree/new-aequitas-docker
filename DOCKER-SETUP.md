# AEQUITAS — Windows Docker Setup

This guide runs the existing Flask application in Docker. MongoDB remains an external database (for example, your existing MongoDB Atlas cluster); this Compose file does not create a new MongoDB database.

## 1. Before you start

- Install and start Docker Desktop.
- Install VS Code (optional, but recommended).
- Make sure Docker Desktop is running before using the commands below.
- Have access to the existing AEQUITAS MongoDB database and its connection string.

## 2. Configure MongoDB and secrets

1. Extract `AEQUITAS-DOCKER-INTEGRATED.zip`.
2. Open the extracted `aequitas-new` folder in VS Code.
3. In the project root, copy `.env.example`.
4. Paste the copy into `backend` and rename the copy to `.env`.
   - Final path: `backend/.env`
5. Open `backend/.env` and replace the `MONGO_URI` placeholder with the connection string for your existing MongoDB Atlas cluster.
6. Set a new, long, random `ADMIN_SECRET_KEY`.
7. Fill in `DISPATCHER_WEBHOOK`, `RETRAIN_DAY`, and `GOOGLE_CLIENT_ID` only if your deployment uses them. `MODEL_DIR` is set to the container path by default.

**Security:** The original `backend/.env` was intentionally not copied into this ZIP. Do not paste real credentials into `.env.example`, commit `backend/.env`, or share it. Rotate MongoDB credentials and any application secret that may previously have been exposed. In MongoDB Atlas, allow network access from the machine running Docker. Avoid opening access to `0.0.0.0/0` unless you understand and accept that risk.

## 3. Build and start

Open a terminal in VS Code (`Terminal` → `New Terminal`). Confirm the terminal is in the folder containing `docker-compose.yml`, then run:

```powershell
docker compose up --build
```

The first build can take several minutes because the application has scientific and geospatial Python dependencies.

When the container starts, open:

- Application: http://localhost:5000/
- Login page: http://localhost:5000/login.html
- Health check: http://localhost:5000/health

The root URL redirects to the login page. The health endpoint queries MongoDB; it will not return healthy if the database is unreachable or the connection string/network access is incorrect.

## 4. Stop the application

Press `Ctrl+C` in the terminal running Compose. Then run:

```powershell
docker compose down
```

This stops and removes the application container. MongoDB data remains in the external MongoDB database.

## 5. Useful commands

```powershell
# Start in the background
docker compose up --build -d

# View application logs
docker compose logs -f aequitas

# Check container status and health
docker compose ps

# Rebuild after changing Python dependencies or the Dockerfile
docker compose up --build

# Stop and remove the container
docker compose down
```

## 6. Troubleshooting

### Docker command is not recognized
Start Docker Desktop, wait until its engine is running, close and reopen the VS Code terminal, then run `docker compose version`.

### MongoDB connection fails
- Check `backend/.env` and confirm `MONGO_URI` is complete and valid.
- URL-encode special characters in the MongoDB username/password.
- Check MongoDB Atlas Network Access for the public IP/network used by the computer running Docker.
- Check the container logs with `docker compose logs -f aequitas`.

### Port 5000 is already in use
Stop the other application using port 5000, or change the left side of the Compose port mapping (for example, `"5001:5000"`). If changed to 5001, open `http://localhost:5001/`.

### The container starts but is marked unhealthy
The `/health` endpoint checks both Flask and MongoDB. Inspect logs and database connectivity; an unhealthy status does not by itself mean the image failed to build.

## 7. Implementation notes

- Flask entry point: `backend/app.py` (`app:app`).
- Gunicorn binds to `0.0.0.0:5000`.
- Flask serves pages from `frontend/`; `/` redirects to `/login.html`.
- `backend/db.py` reads `MONGO_URI` and selects the existing `aequitas` database.
- The existing `backend/models/chennai_walk.graphml` is included and mounted from the extracted project.
- The supplied requirements file was UTF-16 LE. Its original pinned dependencies were retained and the file was converted to UTF-8 for standard pip installation.
- The container runs one Gunicorn worker. No algorithm modules were intentionally rewritten.
- The Docker image and application have not been tested against your live MongoDB account from this environment. Follow the steps above and verify your own build, startup, database connection, and application workflows.
