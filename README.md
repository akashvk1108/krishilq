# KrishiIQ — AI-Powered Agricultural Advisory System

## Stack
| Layer | Technology |
|---|---|
| Backend API | FastAPI (Python) |
| Database | PostgreSQL + Redis |
| AI/ML | EfficientNet B4 (disease) · GNN (spread risk) · Rule-based (advisory) |
| Web Dashboard | React + Vite + TailwindCSS + Recharts + Leaflet |
| Mobile App | Flutter + Riverpod + go_router |
| Infrastructure | Docker Compose |

---

## Quick Start

### Prerequisites
- Docker Desktop
- Node.js 20+
- Flutter 3.x SDK
- Python 3.11+

### API keys (required for AI & Google Maps)

Copy templates and add your keys locally (**never commit** `.env.local`):

```bash
cp backend/.env.local.example backend/.env.local
cp web-dashboard/.env.example web-dashboard/.env.local
```

| Variable | Purpose |
|---|---|
| `OPENAI_API_KEY` | AI advisories, disease treatment, farmer chat |
| `GOOGLE_MAPS_API_KEY` | Web farm map (also set as `VITE_GOOGLE_MAPS_API_KEY`) |
| `OPENWEATHER_API_KEY` | Live weather (optional; mock if unset) |

### Run backend + dashboard with Docker

```bash
cp backend/.env.example backend/.env
# Also create backend/.env.local with OPENAI_API_KEY and GOOGLE_MAPS_API_KEY
docker-compose up --build
```

- API: http://localhost:8000
- API Docs: http://localhost:8000/docs
- Dashboard: http://localhost:5173

### Run backend manually

```bash
cd backend
pip install -r requirements.txt
cp .env.example .env
uvicorn app.main:app --reload
```

### Run web dashboard manually

```bash
cd web-dashboard
npm install
npm run dev
```

### Run Flutter mobile app

```bash
cd mobile
flutter pub get
flutter run
```

---

## Architecture

```
┌─────────────────┐     ┌─────────────────┐
│  Flutter App     │     │ React Dashboard  │
│  (Farmers)       │     │ (Agri Officers)  │
└────────┬────────┘     └────────┬────────┘
         │                        │
         └────────────┬───────────┘
                      │ REST API
              ┌───────▼────────┐
              │  FastAPI       │
              │  (Python)      │
              │                │
              │  ┌──────────┐  │
              │  │EfficientNet│ │  ← Crop disease detection
              │  │   GNN    │  │  ← Pest spread risk
              │  │ Advisory │  │  ← Rule-based + ML
              │  └──────────┘  │
              └──┬─────────┬───┘
                 │         │
          ┌──────▼──┐  ┌───▼────┐
          │PostgreSQL│  │ Redis  │
          │          │  │(cache) │
          └──────────┘  └────────┘
```

## Key Features

### Mobile App (Farmers)
- Language selection: English / Hindi / Tamil
- Voice advisory playback (TTS)
- EfficientNet crop disease detection via camera
- Real-time IoT soil sensor data (moisture, pH, NPK)
- Personalized irrigation schedule
- Offline-capable with local caching

### Web Dashboard (Officers)
- District-level crop yield heatmaps
- Farm map with disease outbreak markers and spread risk circles
- Water usage analytics
- Disease alert management (filter by district/severity)
- GNN-based pest spread risk assessment

### Backend API
- JWT auth with refresh tokens
- IoT sensor data ingestion endpoint
- EfficientNet B4 disease detection (16 disease classes)
- GNN field relationship modeling for spread risk
- Rule-based + sensor-driven advisory generation
- OpenWeatherMap integration with Redis caching

## API Endpoints

| Method | Path | Description |
|---|---|---|
| POST | /api/v1/auth/register | Register farmer/officer |
| POST | /api/v1/auth/login | Login |
| GET | /api/v1/farms/ | List my farms |
| POST | /api/v1/farms/ | Create farm |
| POST | /api/v1/sensors/ingest | IoT data ingestion |
| GET | /api/v1/sensors/farm/{id}/latest | Latest sensor data |
| POST | /api/v1/disease/detect | Upload image → EfficientNet |
| GET | /api/v1/advisory/personalized | Get personalized advice |
| GET | /api/v1/weather/forecast | Weather forecast |
| GET | /api/v1/dashboard/overview | Officer dashboard |
| GET | /api/v1/dashboard/pest-spread-risk | GNN risk map |
| GET | /api/v1/dashboard/farmers | Officer farmer list |
| GET | /api/v1/dashboard/farms-map | Farm markers for map |
| GET | /api/v1/dashboard/crop-distribution | Crop analytics |
| POST | /api/v1/ai/chat | Farmer AI assistant (GPT) |
| GET | /api/v1/ai/config/public | Public client config |
# KrishiIQ
