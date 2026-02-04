# ReWinGo – Step-by-Step: Make the Site Work All the Time

Follow these steps **in order**. When you finish, anyone will be able to open your site anytime, even when your PC is off.

---

## Before you start

- [ ] You have a **GitHub** account (free at [github.com](https://github.com)).
- [ ] Your ReWinGo project is in a **GitHub repository** (so we can connect it to Render and Vercel).  
  If not: create a new repo on GitHub, then push your `rewingo-web` (or whole project) folder to it.

---

## Step 1 – Create a free cloud database (MongoDB Atlas)

1. Open **[MongoDB Atlas](https://www.mongodb.com/cloud/atlas)** and sign up / log in.
2. Click **“Build a Database”** (or **Create** → **Cluster**).
3. Choose **M0 FREE** and the region closest to you. Click **Create**.
4. **Create a database user:**
   - In the left menu go to **Database Access** → **Add New Database User**.
   - Choose **Password** authentication.
   - Set a **username** and **password**. **Save the password** somewhere safe.
   - Click **Add User**.
5. **Allow connections from the internet:**
   - In the left menu go to **Network Access** → **Add IP Address**.
   - Click **“Allow Access from Anywhere”** (this adds `0.0.0.0/0`). Confirm.
6. **Get your connection string:**
   - Go back to **Database** (left menu) and click **Connect** on your cluster.
   - Choose **“Connect your application”**.
   - Copy the connection string. It looks like:
     ```text
     mongodb+srv://USERNAME:PASSWORD@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority
     ```
   - Replace `USERNAME` with your database username and `PASSWORD` with your database password.
   - After the `.net/` add the database name: **rewingo**  
     So it ends with: `.mongodb.net/rewingo?retryWrites=true&w=majority`
   - **Save this full string** – you will use it as `MONGODB_URI` in Step 3.

**Check:** You have one connection string that contains your username, password, and `/rewingo?` in the path.

---

## Step 2 – Put your code on GitHub (if not already)

1. Go to **[github.com](https://github.com)** and sign in.
2. If the ReWinGo project is **not** in a repo yet:
   - Click **“New”** to create a new repository.
   - Name it (e.g. `rewingo-web`). Do **not** add a README if your project already has files.
   - Create the repo, then on your PC open a terminal in your project folder and run (replace with your repo URL):
     ```bash
     git init
     git add .
     git commit -m "Initial commit"
     git branch -M main
     git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
     git push -u origin main
     ```
3. If it **is** already in a repo, make sure the latest code is pushed:
   ```bash
   git add .
   git commit -m "Ready for deployment"
   git push
   ```

**Check:** On GitHub you can see your project (e.g. folder `rewingo-web` with `backend` and `frontend` inside).

---

## Step 3 – Deploy the backend on Render

1. Go to **[Render](https://render.com)** and sign up (use “Sign up with GitHub”).
2. Click **“New +”** → **“Web Service”**.
3. Connect your **GitHub** account if asked, then select the **repository** that contains ReWinGo.
4. Configure the service:
   - **Name:** e.g. `rewingo-api`.
   - **Region:** choose one close to you.
   - **Root Directory:** click **“Set”** and type the path to the backend folder.  
     If your repo has `rewingo-web` at the root, use: **`rewingo-web/backend`**.  
     If your repo root is already the backend folder, leave it empty.
   - **Runtime:** **Node**.
   - **Build Command:** `npm install`
   - **Start Command:** `npm start` or `node server.js`
5. **Environment variables** – click **“Add Environment Variable”** and add these one by one:

   | Key            | Value |
   |----------------|--------|
   | `MONGODB_URI`  | The full Atlas connection string from Step 1 (with `/rewingo?`) |
   | `JWT_SECRET`   | A long random string (e.g. 32+ characters). You can use a password generator. |
   | `NODE_ENV`     | `production` |
   | `FRONTEND_URL` | For now use `https://placeholder.vercel.app` – we will change this in Step 5. |

6. Click **“Create Web Service”**. Render will build and deploy. Wait until the status is **“Live”** (green).
7. At the top you’ll see your service URL, e.g. **`https://rewingo-api.onrender.com`**. **Copy this URL** – this is your **backend URL**.

**Check:** Open `https://YOUR-BACKEND-URL/api/health` in the browser. You should see: `{"ok":true,"message":"ReWinGo API + IoT"}`.  
(If it fails, check that `MONGODB_URI` is correct and that you added `/rewingo` in the connection string.)

---

## Step 4 – Deploy the frontend on Vercel

1. Go to **[Vercel](https://vercel.com)** and sign up (use “Continue with GitHub”).
2. Click **“Add New…”** → **“Project”**.
3. Import the **same GitHub repository** you used for Render.
4. Configure the project:
   - **Root Directory:** click **“Edit”** and set it to **`rewingo-web/frontend`** (or the folder that contains `package.json` and `vite.config.js` for the frontend).
   - **Framework Preset:** Vite (Vercel usually detects it).
   - **Build Command:** `npm run build`
   - **Output Directory:** `dist`
5. **Environment variable:**
   - Click **“Environment Variables”**.
   - Name: **`VITE_API_URL`**  
   - Value: your **backend URL from Step 3** + **`/api`**  
     Example: `https://rewingo-api.onrender.com/api`
   - Add it and save.
6. Click **“Deploy”**. Wait until the deployment finishes.
7. Vercel will show your site URL, e.g. **`https://rewingo.vercel.app`** or `https://rewingo-xxx.vercel.app`. **Copy this URL** – this is your **frontend URL** (your live site).

**Check:** Open this URL in the browser. You should see the ReWinGo app (login page if not logged in).  
If the app loads but login/register fails, go to Step 5 and then test again.

---

## Step 5 – Connect frontend and backend (CORS)

1. Go back to **Render** → your **rewingo-api** service → **Environment**.
2. Find **`FRONTEND_URL`** and change its value from `https://placeholder.vercel.app` to your **real Vercel URL** from Step 4 (e.g. `https://rewingo.vercel.app`). No slash at the end.
3. Save. Render will **redeploy** automatically. Wait until it is **Live** again.

**Check:** Open your **Vercel site URL**, then:
- Register a new user.
- Log in.
- Open Dashboard and check that your points/info load.

If that works, your site is **live and working all the time**.

---

## Step 6 – Share your live site

- **Your live site URL** = the Vercel URL (e.g. `https://rewingo.vercel.app`).
- Anyone can open this link anytime. The site runs on the internet: database on MongoDB Atlas, backend on Render, frontend on Vercel. It stays up even when your PC is off.

---

## Quick reference

| What        | Where        | URL / value |
|------------|--------------|-------------|
| Database   | MongoDB Atlas| Connection string → `MONGODB_URI` |
| Backend API| Render       | e.g. `https://rewingo-api.onrender.com` |
| Live site  | Vercel       | e.g. `https://rewingo.vercel.app` |

**If something breaks:**
- **Health check:** `https://YOUR-RENDER-URL/api/health` should return `{"ok":true,"message":"ReWinGo API + IoT"}`.
- **Frontend:** In Vercel, `VITE_API_URL` must be exactly: `https://YOUR-RENDER-URL/api`.
- **Backend:** In Render, `FRONTEND_URL` must be exactly your Vercel URL (no trailing slash).
- **Database:** In Render, `MONGODB_URI` must be the full Atlas string including `/rewingo?` and the correct password.

You’re done when: you can open the Vercel URL, register, log in, and use the app – and it keeps working after you close your computer.
