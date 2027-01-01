# GeoDrishti-NER

**Physics-informed, multi-modal landslide risk monitoring prototype for North Eastern Region (NER), India.**

GeoDrishti-NER combines a React monitoring dashboard, a Node.js API, a Python risk-analysis service, and a MySQL data store. This is an academic prototype for demonstration and further validation, not a certified operational early-warning system.

## Features

- Interactive map of monitoring locations.
- Sensor readings for rainfall, soil moisture, pore pressure, and slope tilt.
- Risk-analysis outputs including Factor of Safety (FoS), risk score, and risk category.
- Prediction history, alerts, and analytics views.
- Simulated SMS notification workflow for demonstration.

## Technology stack

| Layer | Technology |
| --- | --- |
| Frontend | React, Vite |
| Mapping | Leaflet, React Leaflet |
| Charts | Recharts |
| HTTP client | Axios |
| Backend | Node.js, Express |
| Risk service | Python, FastAPI |
| Database | MySQL |

## Repository structure

The current source files are kept at the repository root:

- `App.jsx`, `App.css`, `main.jsx`, `index.css` — React application.
- `server.js`, `db.js` — Node.js API and database connection.
- `api.py`, `risk_engine.py` — FastAPI service and prototype risk calculations.
- `package.json` — JavaScript scripts and dependencies.
- `requirements.txt` — Python service dependencies.

## Prerequisites

- Node.js 20.19+ or 22.12+ and npm (required by the current Vite version).
- Python 3.10 or later.
- MySQL server with the project database schema and data configured.

## Configuration

Copy `.env.example` to `.env` and update the values for your environment. Never commit real credentials, passwords, or API keys.

The frontend uses `VITE_API_URL` as its API base URL. Leave it empty to use same-origin API requests, or set it to `http://localhost:5000` for local development.

The backend uses `DB_HOST`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`, and `ML_API_URL`.

## Run locally

Install JavaScript dependencies:

```bash
npm install
```

Install Python dependencies:

```bash
python -m pip install -r requirements.txt
```

Start the Python risk service:

```bash
uvicorn api:app --host 0.0.0.0 --port 8000
```

Start the Node.js API in another terminal:

```bash
npm run start:server
```

Start the React development server:

```bash
npm run dev
```

Vite prints the frontend development URL in the terminal. The Node.js health endpoint is `/api/health`; the Python service health endpoint is `/health`.

## Build

```bash
npm run build
npm run preview
```

The production frontend files are generated in `dist/`.

## Deployment notes

This is a multi-service application. A static frontend host alone cannot run the Express API, FastAPI service, or MySQL database. Deploy and configure all required services separately, then set `VITE_API_URL` to the public Node.js API URL at frontend build time and set `ML_API_URL` on the backend to the public Python service URL.

A MySQL schema/seed dump and deployment manifests are not currently included in this repository. The app should not be described as fully deployed until the API, ML service, database, and frontend have all been configured and verified.

## Prototype limitations

- The current risk engine uses a transparent weighted rule-based score. It should not be described as a validated trained machine-learning model.
- The SMS interface simulates sending; it does not deliver real SMS messages.
- Risk thresholds and model inputs need domain-expert review, field validation, and calibration before operational use.

## Safety and intended use

This project is an academic software prototype. Do not use its outputs as the sole basis for evacuation, engineering, or emergency-response decisions. Follow official local authorities and qualified geotechnical professionals.

## Maintainer

**Kunal Mahajan** · [GitHub](https://github.com/kunal07-cmyk)
