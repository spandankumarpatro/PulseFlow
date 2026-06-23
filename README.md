# PulseFlow

AI-Powered Cloud-Native Recommendation Platform built using React, FastAPI, PostgreSQL, Redis and Docker.

---

## Dashboard

<img src="./screenshots/dashboard.png" width="100%">

### Features
- User interaction analytics
- Event tracking
- System health monitoring
- Platform status dashboard

---

## Recommendations

<img src="./screenshots/recommendations.png" width="100%">

### Features
- Personalized recommendations
- Ranking engine
- Play / Like / Skip actions
- User engagement tracking

---

## Analytics

<img src="./screenshots/analytics.png" width="100%">

### Features
- Engagement analytics
- User behavior visualization
- Recommendation performance metrics

---

## Tech Stack

### Frontend
- React
- Axios
- React Router
- Recharts

### Backend
- FastAPI
- SQLAlchemy
- Pydantic

### Database
- PostgreSQL

### Cache
- Redis

### DevOps
- Docker
- Docker Compose

---

## Architecture

```text
React Frontend
      │
      ▼
FastAPI Backend
      │
 ┌────┴────┐
 ▼         ▼
PostgreSQL Redis
```

---

## API Endpoints

### Recommendations

```http
GET /recommendations
```

### Analytics

```http
GET /analytics
```

### Events

```http
GET /events
POST /events
```

---

## Run Locally

### Backend

```bash
docker compose up --build
```

### Frontend

```bash
cd frontend
npm install
npm run dev
```

---

## Author

Spandan Kumar Patro

SRM Institute of Science and Technology