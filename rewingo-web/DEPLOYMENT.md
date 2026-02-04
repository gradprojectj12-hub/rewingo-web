# ReWinGo – Database & Making the Site Work 24/7

## What database are we using?

**ReWinGo uses MongoDB.**

- **Technology:** [MongoDB](https://www.mongodb.com/) (NoSQL document database)
- **In the project:** We use **Mongoose** (Node.js library) to connect to MongoDB and define models (User, Machine, Session, etc.)
- **Connection:** The backend reads the connection string from the `MONGODB_URI` environment variable (see `backend/config/db.js` and `backend/.env`).

**Right now (on your PC):**
- If you use `MONGODB_URI=mongodb://localhost:27017/rewingo`, the app talks to **MongoDB on your own computer**. When you turn off your PC, both the site and the database stop.

**To have the site and database working all the time (so anyone can open it anytime):**
- Use **MongoDB Atlas** (free cloud database). Then the database runs on the internet 24/7, and you deploy the backend and frontend to a hosting service (see below).

---

## Making the site work 24/7 (so anyone can open it anytime)

To have the site **running on its own** and **available anytime** (even when your computer is off), you need to:

1. **Put the database in the cloud** → MongoDB Atlas (free tier).
2. **Host the backend (Node/Express)** → e.g. Render, Railway, Fly.io.
3. **Host the frontend (React)** → e.g. Vercel, Netlify, or same server as backend.

Then users open the **frontend URL** (e.g. `https://your-app.vercel.app`) and the site keeps working.

---

## Step-by-step: Deploy so the site runs 24/7

### 1. Database: MongoDB Atlas (free, always on)

1. Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas) and create a free account.
2. Create a **free cluster** (e.g. M0).
3. In **Database Access**, add a database user (username + password). Remember the password.
4. In **Network Access**, add **0.0.0.0/0** (allow from anywhere) so your hosted backend can connect.
5. Click **Connect** on your cluster → **Connect your application** → copy the connection string. It looks like:
   ```text
   mongodb+srv://USERNAME:PASSWORD@cluster0.xxxxx.mongodb.net/rewingo?retryWrites=true&w=majority
   ```
6. Replace `USERNAME` and `PASSWORD` with your database user. This will be your **production** `MONGODB_URI`.

You will use this `MONGODB_URI` in your **backend** hosting (e.g. Render) in the next step.

---

### 2. Backend: Deploy to Render (free tier, always on)

1. Push your project to **GitHub** (if not already).
2. Go to [Render](https://render.com) and sign up (free).
3. **New** → **Web Service**.
4. Connect your GitHub repo and select the **backend** (e.g. root of `rewingo-web` or the folder that contains `backend/`).
5. **Settings:**
   - **Root Directory:** `rewingo-web/backend` (or `backend` if you only uploaded the backend folder).
   - **Build Command:** `npm install`
   - **Start Command:** `node server.js` or `npm start`
   - **Environment variables** (add in Render dashboard):
     - `MONGODB_URI` = your Atlas connection string from step 1
     - `JWT_SECRET` = a long random string (e.g. generate one and keep it secret)
     - `NODE_ENV` = `production`
     - `FRONTEND_URL` = your frontend URL from step 3 (e.g. `https://your-app.vercel.app`)
6. Deploy. Render will give you a URL like `https://rewingo-api.onrender.com`. This is your **backend URL**.

---

### 3. Frontend: Deploy to Vercel (free, always on)

1. Go to [Vercel](https://vercel.com) and sign up (free).
2. **Add New** → **Project** → import your GitHub repo.
3. **Settings:**
   - **Root Directory:** `rewingo-web/frontend`
   - **Build Command:** `npm run build`
   - **Output Directory:** `dist`
   - **Environment variable:**
     - `VITE_API_URL` = your backend URL from step 2 + `/api`  
       Example: `https://rewingo-api.onrender.com/api`
4. Deploy. Vercel will give you a URL like `https://rewingo.vercel.app`. This is your **site URL** — **anyone can open this anytime**.

---

### 4. Connect everything

- In **Render** (backend), set `FRONTEND_URL` to your Vercel URL (e.g. `https://rewingo.vercel.app`) so the API allows requests from your frontend.
- In **Vercel** (frontend), `VITE_API_URL` must point to the Render backend URL + `/api`.

After this, when someone opens the Vercel URL, the site runs from the internet: frontend on Vercel, backend on Render, database on MongoDB Atlas. It keeps working even when your PC is off.

---

## Summary

| Part        | What we use        | For 24/7, use              |
|------------|--------------------|----------------------------|
| **Database** | **MongoDB** (Mongoose) | **MongoDB Atlas** (free)   |
| **Backend**  | Node.js + Express   | **Render** (or Railway, etc.) |
| **Frontend** | React (Vite)        | **Vercel** (or Netlify)    |

- **Database:** MongoDB. For “site works anytime,” use MongoDB Atlas so the DB is in the cloud.
- **Site works 24/7:** Deploy backend + frontend to cloud hosts and connect the frontend to the backend URL; then anyone can open the site at any time.
