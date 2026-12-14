# MargMitra – ಮಾರ್ಗಮಿತ್ರ
### Bengaluru BMTC Smart Public Transport Companion

<p align="center">
  <strong>Plan smarter. Travel better. Navigate Bengaluru with confidence.</strong>
</p>

<p align="center">
  <a href="https://margmitra.onrender.com/">Live Demo</a> •
  <a href="https://github.com/ashwinii-17/MargMitra">GitHub Repository</a>
</p>

---

## 🚀 Live Demo

**Try MargMitra:** https://margmitra.onrender.com/

> Hosted on Render's free instance. The application may take around 50 seconds to respond after a period of inactivity while the service wakes up.

## 📌 About the Project

MargMitra (ಮಾರ್ಗಮಿತ್ರ) is a web-based public transportation companion designed for Bengaluru BMTC commuters.

It helps users discover bus routes, plan journeys, explore nearby bus stops, estimate fares, check timetables, and understand route connectivity through interactive maps and transport analytics.

The application uses BMTC GTFS-based transport data and graph algorithms to provide different journey-planning options.

**Technology Stack:** React 18, Vite, Tailwind CSS, Leaflet, OpenStreetMap, Recharts, FastAPI, Python, SQLite, BFS and Dijkstra algorithms.

---

## ✨ Key Features

| Feature | Description |
|---|---|
| Dashboard | Quick search, recent journeys, favourite routes and busiest hubs |
| Journey Planner | Find routes using fastest, fewest changes, minimum stops and shortest-distance options |
| Live Tracking | Simulated bus positions and next-stop information based on scheduled timetables |
| Nearby Stops | Find nearby BMTC stops using browser geolocation or map selection |
| Fare Estimator | Check available GTFS fares and calculate estimated fares |
| Routes & Timetables | Search routes, explore stops, view route maps and service timetables |
| My Trips | Save journeys, view travel history and manage favourite routes |
| Analytics | Compare BFS and Dijkstra performance and explore route-planning statistics |

## 🚌 Journey Planning

MargMitra provides multiple journey options:

- Fastest journey
- Fewest bus changes
- Minimum stops
- Shortest-distance journey

Each option can display journey details such as estimated travel time, distance, fare, transfers and route maps.

## 🗺️ Maps & Nearby Stops

- Interactive maps using Leaflet and OpenStreetMap.
- Browser-based location detection.
- Nearby BMTC bus stop discovery.
- Estimated walking distance to stops.
- Scheduled departure information where available.

## 💰 Fare Estimation

MargMitra uses available GTFS fare information to provide fare details.

- Exact fare when a matching GTFS fare-table entry exists.
- Estimated fare when an exact entry is unavailable.
- Distance-based fare estimation.
- Fare comparison and visualization.

## 📊 Transport Analytics

The Analytics module compares different route-search approaches:

- Breadth-First Search (BFS)
- Dijkstra's algorithm
- Round-based BFS (RAPTOR-style)

It provides comparisons involving execution time, nodes visited, stops, distance and journey duration.

---

## 🧠 Algorithms & Technical Approach

### 1. Breadth-First Search (BFS)

Used to find journeys with the minimum number of stops in an unweighted graph.

### 2. Dijkstra's Algorithm

Used to find optimized journeys based on weighted criteria such as travel time and distance.

### 3. Round-Based BFS

A RAPTOR-style approach used to identify journeys with fewer bus changes, with distance used as a tie-breaker.

### 4. Transport Graph

The backend builds an in-memory graph using stops, route patterns and scheduled trip information.

The graph includes:

- Boarding connections
- Riding connections
- Alighting connections
- Walking connections between nearby stops

---

## 🗃️ Dataset & Data Handling

The application uses BMTC GTFS transport data from [Vonter/bmtc-gtfs](https://github.com/Vonter/bmtc-gtfs).

The existing recovered dataset has the following limitations:

- 11 of 12 GTFS files were intact and CRC-verified.
- The recovered `stop_times.txt` data contains 1,059,190 valid rows.
- These rows cover 33,043 complete trips and 3,278 routes.
- For some routes without recovered stop-time information, stop sequences are derived from available fare rules and route shapes.
- 674 routes have neither stop-times nor fare data in the recovered files; only their paths are displayed.

**Data accuracy and transparency:**

- Derived stop sequences are labelled as derived.
- Estimated travel times are labelled as estimated.
- Exact GTFS fares are distinguished from estimated fares.
- Live bus positions are simulated from timetable data and are not real-time GPS tracking.

---

## 🛠️ Technology Stack

| Category | Technologies |
|---|---|
| Frontend | React 18, Vite, Tailwind CSS |
| Mapping | Leaflet, React Leaflet, OpenStreetMap |
| Data Visualization | Recharts |
| Backend | Python, FastAPI |
| Database | SQLite |
| Algorithms | BFS, Dijkstra, Round-based BFS |
| Transport Data | GTFS |
| Deployment | Docker, Render |
| Version Control | Git, GitHub |

---

## 🏗️ System Architecture

```text
                USER
                  |
                  v
          REACT FRONTEND
           (Vite + UI)
                  |
                  v
           FASTAPI BACKEND
                  |
          +-------+-------+
          |               |
          v               v
     ROUTE ENGINE      SQLITE DB
     BFS / DIJKSTRA    GTFS DATA
          |               |
          +-------+-------+
                  |
                  v
        JOURNEY RESULTS
                  |
          +-------+-------+
          |               |
          v               v
      ROUTE MAPS       ANALYTICS
```

---

## 💻 Local Installation & Setup

### Prerequisites

- Python 3.10+
- Node.js 18+
- npm
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/ashwinii-17/MargMitra.git
cd MargMitra
```

### 2. Set Up the Backend

```bash
cd backend

python -m venv .venv
```

Activate the virtual environment:

**Windows:**
```powershell
.venv\Scripts\activate
```

**Linux / macOS:**
```bash
source .venv/bin/activate
```

Install dependencies:

```bash
pip install -r requirements.txt
```

### 3. Prepare the GTFS Database

Extract the GTFS dataset from a complete ZIP file:

```bash
python -m ingest.extract_gtfs --zip /path/to/bus.zip
```

Or extract from the available split archive parts:

```bash
python -m ingest.extract_gtfs --parts bus.zip.part00 bus.zip.part01 bus.zip.part02 bus.zip.part03 bus.zip.part04 bus.zip.part05 bus.zip.part06
```

Build the SQLite database:

```bash
python -m ingest.build_db
```

This generates:

```text
backend/data/margmitra.db
```

### 4. Start the Backend

From the `backend` directory:

```bash
uvicorn app.main:app --reload --port 8000
```

Backend API:

```text
http://localhost:8000
```

Interactive API documentation:

```text
http://localhost:8000/docs
```

### 5. Set Up the Frontend

Open another terminal:

```bash
cd frontend
npm install
npm run dev
```

Frontend development server:

```text
http://localhost:5173
```

### 6. Production Build

```bash
cd frontend
npm run build
```

The generated production files are served by FastAPI when available.

---

## 🔌 API Endpoints

| Endpoint | Method | Purpose |
|---|---|---|
| `/api/meta` | GET | Application metadata |
| `/api/stats` | GET | Transport statistics |
| `/api/places?q=` | GET | Search places |
| `/api/stops/nearby` | GET | Nearby bus stops |
| `/api/stops/{key}/departures` | GET | Stop departures |
| `/api/routes` | GET | Search routes |
| `/api/routes/{key}` | GET | Route information |
| `/api/routes/{key}/timetable` | GET | Route timetable |
| `/api/plan` | POST | Journey planning |
| `/api/fare/route` | GET | GTFS route fare |
| `/api/fare/estimate` | GET | Estimated fare |
| `/api/live/buses` | GET | Simulated bus positions |
| `/api/live/trip` | GET | Simulated trip information |
| `/api/journeys` | GET / POST / PATCH / DELETE | Journey management |
| `/api/favourites` | GET / POST / DELETE | Favourite routes |
| `/api/analytics/compare` | POST | Algorithm comparison |
| `/api/analytics/benchmark` | GET | Route benchmark |

Interactive API documentation is available at:

`http://localhost:8000/docs`

---

## 📁 Project Structure

```text
MargMitra/
│
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   ├── network.py
│   │   └── userdb.py
│   │
│   ├── ingest/
│   │   ├── extract_gtfs.py
│   │   └── build_db.py
│   │
│   ├── tests/
│   │   └── test_api.py
│   │
│   ├── requirements.txt
│   └── schema.sql
│
├── frontend/
│   ├── src/
│   │   ├── pages/
│   │   └── components/
│   ├── package.json
│   └── vite.config.js
│
├── Dockerfile
├── start.sh
├── .dockerignore
├── .gitignore
└── README.md
```

---

## 🚀 Deployment

MargMitra is deployed using Docker on Render.

**Deployment details:**

- Platform: Render
- Service type: Web Service
- Environment: Docker
- Backend: FastAPI
- Frontend: React production build
- Database: SQLite
- Repository: GitHub

**Live application:** https://margmitra.onrender.com/

The deployment downloads the main SQLite transport database from the project's GitHub Release when required.

**Hosting limitations:**
- The free Render instance may spin down after inactivity.
- Initial requests after inactivity may take around 50 seconds or more.
- The free instance uses ephemeral storage, so user-created data may not persist through restarts or redeployments.

---

## 🧪 Testing

Run backend tests:

```bash
cd backend
pytest -q
```

The project README's existing test suite contains 11 end-to-end API tests against the transport database.

---

## ⚠️ Important Notes

1. Bus numbers displayed in the application use GTFS `route_short_name` values.
2. Live bus tracking is simulated using timetable information; it is not connected to real-time GPS feeds.
3. Some route stop sequences and journey times are derived or estimated because of limitations in the recovered dataset.
4. Fare estimates are clearly distinguished from exact GTFS fare-table results.
5. Walking distances and waiting times are estimates.

---

## 🔮 Future Enhancements

- Integration of verified real-time BMTC GPS feeds, if made available.
- Improved GTFS data coverage.
- More accurate live arrival predictions.
- Enhanced accessibility features.
- Improved mobile experience.
- Additional transport analytics and route recommendations.

---

🙌 Acknowledgements

Vonter/bmtc-gtfs – BMTC GTFS transport data.

OpenStreetMap – Map data.

Leaflet – Interactive mapping library.

FastAPI – Backend framework.

React – Frontend library.

👩‍💻 Project Links

Project: MargMitra – Bengaluru BMTC Companion

GitHub: https://github.com/ashwinii-17/MargMitra

Live Demo: https://margmitra.onrender.com/

<p align="center">
  <strong>MargMitra – Making Bengaluru Bus Travel Smarter.</strong>
</p>
