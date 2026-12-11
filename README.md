# AEQUITAS
## Smart Logistics, Package Allocation and Driver Management System

---

## 1. PROJECT BACKGROUND

AEQUITAS is a Smart Logistics, Package Allocation and Driver Management System designed to support package management, driver management, dispatcher operations, administrative controls, package tracking and intelligent package allocation.

The application uses geographic information from the Chennai OpenStreetMap walking network and a weighted scoring and allocation approach to support logistics operations.

The system is developed using Python Flask for backend processing, HTML, CSS and JavaScript for the frontend, and MongoDB for database management.

The project aims to organize logistics operations through an integrated application that connects package information, driver capacity and allocation-related processing.

## 2. PROJECT TITLE AND TECHNOLOGY

| Component | Technology |
|---|---|
| Project Name | AEQUITAS |
| Project Domain | Smart Logistics and Package Management |
| Backend | Python Flask |
| Frontend | HTML, CSS, JavaScript |
| Database | MongoDB |
| Geographic Data | Chennai OpenStreetMap Walking Network |
| Graph Format | GraphML |
| Containerization | Docker |
| Container Orchestration | Docker Compose |
| Backend Port | 5000 |

### Application URL

**Local Development URL:**

http://localhost:5000/

**Health Check URL:**

http://localhost:5000/health

## 3. DATASET AND SOURCE DETAILS

### 3.1 Dataset Source

AEQUITAS uses geographic network data obtained from the Chennai OpenStreetMap walking network.

**Geographic Resource:**

`backend/models/chennai_walk.graphml`

The GraphML file provides the geographic walking-network resource used by the clustering module.

### 3.2 Dataset Types

| Dataset / Resource | Format | Purpose |
|---|---|---|
| Chennai Walking Network | GraphML | Geographic network information |
| Application Database | MongoDB | Application data storage |
| Package Information | MongoDB records | Package management |
| Driver Information | MongoDB records | Driver management |

The exact dataset record counts, labels and collection schemas have not yet been verified.

### 3.3 Core Domain Knowledge

The project incorporates the following domain areas:

- Smart Logistics Management
- Package Allocation
- Driver Management
- Geographic Package Clustering
- Driver Capacity Management
- Package Difficulty Scoring
- Allocation Balancing
- Package Tracking
- Dispatcher and Administrative Operations

### 3.4 Model Features and Purpose

AEQUITAS implements a weighted scoring and allocation approach.

Its main algorithm modules include:

| Module | Purpose |
|---|---|
| Geographic Clustering | Organizes packages using geographic information |
| Package Scoring | Calculates package or cluster difficulty scores |
| Allocation Balancing | Supports balanced package allocation |
| Capacity Management | Calculates driver capacity |
| Processing Pipeline | Coordinates allocation-related processing |

The system should be described as a weighted algorithmic allocation system, not as a trained machine-learning prediction model.

## 4. INSTALLATION AND SETUP

### 4.1 Clone Repository

GitHub Repository:

https://github.com/Amirthashree/new-aequitas-docker

Clone the repository using:

```bash
git clone https://github.com/Amirthashree/new-aequitas-docker.git
```

Navigate to the project directory:

```bash
cd new-aequitas-docker
```

Open the project in Visual Studio Code:

```bash
code .
```

### 4.2 Development Requirements

The project uses the following technologies:

- Python
- Flask
- MongoDB
- HTML
- CSS
- JavaScript
- Docker Desktop
- Docker Compose
- Visual Studio Code

### 4.3 Configure Environment Variables

Create the environment file by copying the example configuration:

**Windows PowerShell:**

```powershell
Copy-Item .env.example backend/.env
```

Open the environment file:

```powershell
code backend/.env
```

Configure the MongoDB connection string:

```env
MONGO_URI=your_mongodb_connection_string
MODEL_DIR=/app/backend/models
ADMIN_SECRET_KEY=your_new_secret_key
```

Configure any other required environment variables according to the application configuration.

**Important:** The actual MongoDB credentials and application secrets must remain private. The `backend/.env` file should not be committed to GitHub.

### 4.4 Run the Application Using Docker

Start Docker Desktop and wait until the Docker Engine is running.

From the project root directory, execute:

```bash
docker compose up --build
```

This command builds the Docker image and starts the Flask application using the Docker Compose configuration.

### 4.5 Open Application in Browser

After successful container startup, access:

```text
http://localhost:5000/
```

Health-check endpoint:

```text
http://localhost:5000/health
```

## 5. APPLICATION ARCHITECTURE

AEQUITAS follows a backend-and-frontend architecture with an external MongoDB database.

### 5.1 Architecture Components

**Frontend Layer**

- HTML
- CSS
- JavaScript
- Login interface
- Admin interface
- Dispatcher interface
- Driver interface
- Package management
- Package tracking

**Backend Layer**

- Flask application
- Authentication
- Package management routes
- Driver management routes
- Administrative routes
- Public routes
- Allocation algorithms
- Processing pipeline

**Database Layer**

- MongoDB
- Existing `aequitas` database
- Application data storage

**Geographic Layer**

- Chennai OpenStreetMap walking network
- GraphML geographic resource

### 5.2 Architecture Workflow

```text
              USER
                |
                v
          WEB BROWSER
                |
                v
          FRONTEND LAYER
         HTML / CSS / JS
                |
                v
          FLASK BACKEND
             PORT 5000
                |
        -------------------
        |                 |
        v                 v
   API ROUTES       ALGORITHM MODULES
        |                 |
        |          -------------------
        |          |        |        |
        |          v        v        v
        |       CLUSTER  SCORING  BALANCER
        |          |        |        |
        |          ---------|--------
        |                   |
        |                   v
        |              CAPACITY
        |                   |
        |                   v
        |               PIPELINE
        |                   |
        -----------|---------
                    |
                    v
                 MONGODB
```

## 6. CONCEPT AND SOURCE CODE DETAILS

### 6.1 Main Backend Modules

| Source File | Description |
|---|---|
| `backend/app.py` | Flask application, API routes, frontend serving and health endpoint |
| `backend/db.py` | MongoDB client and `aequitas` database selection |
| `backend/cluster.py` | Geographic package clustering and walking-network graph usage |
| `backend/scoring.py` | Cluster and package difficulty scoring |
| `backend/balancer.py` | Allocation balancing |
| `backend/capacity.py` | Driver capacity calculation |
| `backend/pipeline.py` | Allocation processing pipeline |
| `backend/*_routes.py` | Authentication, driver, admin, tracking and package API routes |

### 6.2 Database Connectivity

The application uses MongoDB as its database.

The database connection is implemented in:

`backend/db.py`

The MongoDB connection string is obtained through the `MONGO_URI` environment variable.

The application connects to the existing `aequitas` database.

Docker Compose uses the existing external MongoDB service. It does not automatically create or migrate the MongoDB database.

## 7. ALGORITHM WORKFLOW

AEQUITAS implements a weighted scoring and allocation workflow using multiple algorithm modules.

### 7.1 Algorithm Components

**1. Geographic Clustering**

Uses geographic information and the Chennai walking-network graph to support package clustering.

**2. Package Scoring**

Calculates package or cluster difficulty scores.

**3. Capacity Management**

Calculates driver capacity to support allocation decisions.

**4. Allocation Balancing**

Balances allocation using the implemented balancing logic.

**5. Processing Pipeline**

Coordinates the algorithm modules as part of the allocation workflow.

### 7.2 Algorithm Flow

```text
       PACKAGE INFORMATION
                |
                v
       GEOGRAPHIC CLUSTERING
                |
                v
        PACKAGE SCORING
                |
                v
       DRIVER CAPACITY
          CALCULATION
                |
                v
       ALLOCATION BALANCING
                |
                v
       PROCESSING PIPELINE
                |
                v
       ALLOCATION RESULTS
```

The diagram represents the main algorithm components and their conceptual relationship. Exact execution order and intermediate data transformations should be confirmed against the implementation before treating this as a detailed execution trace.

## 8. WORKFLOW STAGES

The application supports the following major operational areas:

| Stage | Module | Purpose |
|---|---|---|
| 1 | Authentication | User authentication |
| 2 | Package Management | Package-related operations |
| 3 | Driver Management | Driver-related operations |
| 4 | Geographic Clustering | Geographic package organization |
| 5 | Package Scoring | Difficulty scoring |
| 6 | Capacity Management | Driver capacity calculation |
| 7 | Allocation Balancing | Balanced allocation |
| 8 | Package Tracking | Package tracking operations |
| 9 | Administrative Operations | Administrative controls |

## 9. PROJECT STRUCTURE

```text
aequitas-new/
│
├── Dockerfile
├── docker-compose.yml
├── .dockerignore
├── .env.example
├── README.md
├── DOCKER-SETUP.md
│
├── backend/
│   ├── app.py
│   ├── auth.py
│   ├── auth_routes.py
│   ├── admin_package_routes.py
│   ├── driver_routes.py
│   ├── entrix_routes.py
│   ├── public_routes.py
│   ├── upload_routes.py
│   │
│   ├── balancer.py
│   ├── capacity.py
│   ├── cluster.py
│   ├── scoring.py
│   ├── pipeline.py
│   ├── db.py
│   │
│   ├── requirements.txt
│   │
│   └── models/
│       └── chennai_walk.graphml
│
└── frontend/
    ├── index.html
    ├── login.html
    ├── admin.html
    ├── dispatcher.html
    ├── driver.html
    ├── driver_onboarding.html
    ├── entrix.html
    ├── packages.html
    └── tracker.html
```

## 10. DOCKER DEPLOYMENT

The application is containerized using Docker and Docker Compose.

### Docker Components

| File | Responsibility |
|---|---|
| `Dockerfile` | Defines the application image |
| `docker-compose.yml` | Configures application container execution |
| `.dockerignore` | Excludes unnecessary files from the Docker build context |
| `.env.example` | Provides environment configuration template |
| `DOCKER-SETUP.md` | Provides Docker installation and execution instructions |

### Docker Execution

Build and start:

```bash
docker compose up --build
```

View running containers:

```bash
docker compose ps
```

View application logs:

```bash
docker compose logs -f
```

Stop containers:

```bash
docker compose down
```

## 11. VALIDATION STATUS

The source files and Docker configuration have been inspected and packaged.

The following validation status applies:

| Validation | Status |
|---|---|
| Project source inspection | Completed |
| Python syntax compilation | Passed |
| Docker Compose YAML parsing | Passed |
| Requirements encoding conversion | Completed |
| Docker image build | Pending |
| Flask container startup | Pending |
| MongoDB connectivity | Pending |
| Health endpoint verification | Pending |
| End-to-end application testing | Pending |

Docker image building, live database connectivity and browser-based functionality must be tested in an environment with a running Docker Engine and valid MongoDB credentials.

No unverified performance measurements or experimental results are presented as actual results.

---

## 12. CONFIGURATION AND SECURITY

- MongoDB credentials are provided through environment variables.
- The application secret must be generated securely.
- The actual `.env` file must not be committed to GitHub.
- The original environment credentials should be rotated if previously exposed.
- The existing external MongoDB database is retained.
- Python virtual environments, Git history, bytecode and unnecessary cache files are excluded from the integrated Docker package.

---

**Repository:** https://github.com/Amirthashree/new-aequitas-docker

**Application:** AEQUITAS – Smart Logistics, Package Allocation and Driver Management System
