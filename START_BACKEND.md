# How to Start Backend Server

## The Problem
Your frontend is trying to connect to the backend at `http://localhost:4000`, but the backend server isn't running.

## Solution: Start the Backend

### Step 1: Open a NEW Terminal Window

Open a **separate terminal/PowerShell window** (keep your frontend running in the current one).

### Step 2: Navigate to Project Folder

```bash
cd C:\CollegeWebsite
```

### Step 3: Start Backend Server

```bash
npm run dev:server
```

### Step 4: Look for This Message

You should see:
```
API server running on http://localhost:4000
```

If you see **errors**, they will tell you what's wrong. Common issues:

#### Error: "Can't reach database server"
- **Solution**: Make sure MySQL is running
- Check: Open MySQL Workbench or run `mysql -u root -p`

#### Error: "Access denied for user"
- **Solution**: Check your `.env` file has correct password
- The password `Bunty@007` should be URL-encoded as `Bunty%40007`

#### Error: "Unknown database 'departmental_data'"
- **Solution**: Create the database first:
  ```sql
  CREATE DATABASE departmental_data;
  ```

### Step 5: Test Backend

Once you see "API server running", test it:

**Option A: Open in browser**
- Go to: `http://localhost:4000/api/health`
- Should show: `{"status":"ok"}`

**Option B: Use PowerShell**
```powershell
Invoke-WebRequest -Uri "http://localhost:4000/api/health"
```

---

## Quick Fix Summary

1. **Open new terminal** (keep frontend running)
2. **Run**: `cd C:\CollegeWebsite`
3. **Run**: `npm run dev:server`
4. **Wait for**: "API server running on http://localhost:4000"
5. **Go back to frontend** and try logging in again

---

## Alternative: Start Both Together

If you want to start both backend and frontend from one command:

```bash
npm run dev
```

This starts both servers together, but you won't see separate outputs clearly.

---

## Still Having Issues?

Share the **error message** you see when running `npm run dev:server` and I'll help fix it!
