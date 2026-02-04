# ReWinGo - MERN Web App + IoT

Web application for the ReWinGo recycling rewards project, built with **MERN** (MongoDB, Express, React, Node.js) and **IoT** connectivity via WebSocket.

## Features

- **User auth**: Register, login, JWT
- **Dashboard**: Points, how it works
- **Machines (IoT)**: List recycling machines with real-time status (WebSocket)
- **Sessions**: User recycling sessions and points earned
- **Admin**: Stats, users, login logs
- **IoT WebSocket**: Machines connect to `/iot?type=machine&machineId=xxx`; clients get real-time updates

## Prerequisites

- **Node.js** 18+
- **MongoDB** (local or Atlas)

## Database

This project uses **MongoDB** as the database. We connect to it with **Mongoose** from the backend. Data (users, machines, sessions, etc.) is stored in MongoDB. You can run MongoDB locally or use **MongoDB Atlas** (free cloud) so the database is always available. See **[DEPLOYMENT.md](./DEPLOYMENT.md)** for database details and how to make the site run 24/7 so anyone can open it anytime.

## Setup

### 1. Backend

```bash
cd rewingo-web/backend
npm install
```

Create a `.env` file (copy from `env.example.txt`):

```
PORT=5000
MONGODB_URI=mongodb://localhost:27017/rewingo
JWT_SECRET=your-super-secret-key-change-in-production
NODE_ENV=development
```

Start the server:

```bash
npm run dev
```

Server runs at `http://localhost:5000`. IoT WebSocket: `ws://localhost:5000/iot`.

### 2. Frontend

```bash
cd rewingo-web/frontend
npm install
npm run dev
```

Frontend runs at `http://localhost:3000` and proxies `/api` and `/iot` to the backend.

### 3. Create first admin user

After backend and MongoDB are running, create an admin in MongoDB:

```javascript
// In MongoDB shell or Compass
use rewingo
db.users.insertOne({
  firstName: "Admin",
  lastName: "User",
  email: "admin@rewingo.com",
  password: "<bcrypt hash - use register API first then update>",
  role: "admin",
  points: 0
})
```

**Easier:** Register a normal user via the app (Register page), then in MongoDB set that user's `role` to `"admin"`:

```javascript
db.users.updateOne({ email: "your@email.com" }, { $set: { role: "admin" } })
```

### 4. IoT machine connection (optional)

Machines (or a simulator) can connect to the WebSocket to report status:

- URL: `ws://localhost:5000/iot?type=machine&machineId=MACHINE_01`
- Send JSON: `{"type":"status","status":"online"}` or `{"type":"session_start"}` / `{"type":"session_end"}`

Register the machine in the database (via Admin or API) so it appears on the Machines page.

## API overview

| Method | Path | Description |
|--------|------|-------------|
| POST | /api/auth/register | Register |
| POST | /api/auth/login | Login |
| GET | /api/auth/me | Current user (protected) |
| GET | /api/machines | List machines (public) |
| PATCH | /api/machines/:machineId/status | IoT: update machine status |
| GET | /api/sessions/me | My sessions (protected) |
| POST | /api/sessions | Start session (protected) |
| GET | /api/admin/stats | Admin stats |
| GET | /api/admin/login-logs | Admin login logs |
| GET | /api/users | Admin: list users |

## Project structure

```
rewingo-web/
  backend/          # Node + Express + MongoDB
    config/
    models/
    routes/
    middleware/
    iot/            # WebSocket server for IoT
    server.js
  frontend/         # React (Vite)
    src/
      components/
      context/
      hooks/        # useIoT for WebSocket
      pages/
      services/
```

## Demo / Testing for presentation

Use this flow to test the app and show it (e.g. to your supervisor).

### Before the demo

1. **MongoDB** – Running locally or Atlas with `MONGODB_URI` in `backend/.env`.
2. **Backend** – In one terminal:
   ```bash
   cd rewingo-web/backend
   npm run dev
   ```
   Wait for: `MongoDB connected` and `Server running on port 5000`.
3. **Frontend** – In a second terminal:
   ```bash
   cd rewingo-web/frontend
   npm run dev
   ```
   Open: **http://localhost:3000**

### Demo flow (5–10 minutes)

| Step | What to do | What to show |
|------|-------------|--------------|
| 1 | Open http://localhost:3000 | Home / Login page |
| 2 | Click **Register** → fill form → **Sign Up** | User registration |
| 3 | **Log in** with the same email/password | Login and redirect to Dashboard |
| 4 | On **Dashboard** | User info, points (0) |
| 5 | Go to **Machines** | List of machines (can be empty; mention IoT WebSocket) |
| 6 | Go to **Sessions** | User sessions (empty at first) |
| 7 | (Optional) Make one user admin in MongoDB, then go to **Admin** | Admin dashboard, users, login logs |

### Quick health check

- Backend: open **http://localhost:5000/api/health** → should show `{"ok":true,"message":"ReWinGo API + IoT"}`.
- Frontend: **http://localhost:3000** loads and you can Register/Login.

## Connecting to the Flutter app

The Flutter mobile app can talk to this backend instead of (or in addition to) Supabase:

- Point the app to `http://your-server/api` for REST.
- Use the same JWT after login; send `Authorization: Bearer <token>`.
- For real-time machine status, connect to `ws://your-server/iot?token=<jwt>&type=client`.

You would add an optional “MERN backend” mode in the Flutter app that uses this API and WebSocket when configured.
