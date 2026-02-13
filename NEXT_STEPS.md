# Next Steps After Database Creation

## ✅ Step 1: Complete Database Setup

### 1.1 Create Users Table

Run this in MySQL:

```sql
USE departmental_data;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(255) NOT NULL UNIQUE,
  name VARCHAR(255) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('VIEWER', 'EDITOR', 'ADMIN') NOT NULL DEFAULT 'VIEWER',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

### 1.2 Generate Password Hashes

Open a terminal in your project folder and run:

```bash
npm install bcryptjs
node -e "const bcrypt = require('bcryptjs'); bcrypt.hash('Admin@123', 10).then(h => console.log('Admin hash:', h))"
node -e "const bcrypt = require('bcryptjs'); bcrypt.hash('Viewer@123', 10).then(h => console.log('Viewer hash:', h))"
```

**Copy both hashes** - you'll need them in the next step.

### 1.3 Insert Admin and Viewer Users

**CRITICAL**: Use the exact hashes generated above. Do NOT hash them again!

```sql
USE departmental_data;

INSERT INTO users (email, name, password_hash, role)
VALUES
  ('admin@example.com', 'Admin User', '$2a$10$kDGhN.N.OdAfCx7G4Kp7VeDZ7KtPjwTzKdIVOqX7jBVZa87qT23ie', 'ADMIN'),
  ('viewer@example.com', 'Viewer User', '$2a$10$/WgR3DDE4Q.1KWHcMO6rCeFwUBJuuDlEzhQVE5ma363FeuevhKMay', 'VIEWER');
```

**If you already have users in the database, update them instead:**

```sql
USE departmental_data;

UPDATE users
SET password_hash = '$2a$10$kDGhN.N.OdAfCx7G4Kp7VeDZ7KtPjwTzKdIVOqX7jBVZa87qT23ie'
WHERE email = 'admin@example.com';

UPDATE users
SET password_hash = '$2a$10$/WgR3DDE4Q.1KWHcMO6rCeFwUBJuuDlEzhQVE5ma363FeuevhKMay'
WHERE email = 'viewer@example.com';
```

### 1.4 Create All Module Tables

**Option A: Using MySQL Workbench**
1. Open MySQL Workbench
2. File → Open SQL Script → Select `database_schema.sql`
3. Click "Execute" (⚡ icon)

**Option B: Using MySQL Command Line**
```bash
mysql -u your_username -p departmental_data < database_schema.sql
```

### 1.5 Insert Sample Data

**Option A: Using MySQL Workbench**
1. File → Open SQL Script → Select `sample_data.sql`
2. Click "Execute"

**Option B: Using MySQL Command Line**
```bash
mysql -u your_username -p departmental_data < sample_data.sql
```

### 1.6 Verify Database Setup

Run this to check everything is correct:

```sql
USE departmental_data;

-- Check users
SELECT id, email, name, role FROM users;

-- Check tables exist
SHOW TABLES;

-- Check sample data
SELECT COUNT(*) as total FROM faculty_available;
SELECT * FROM faculty_available LIMIT 3;
```

---

## ✅ Step 2: Configure Backend Environment

### 2.1 Create `.env` File

Create a file named `.env` in the **root folder** (`C:\CollegeWebsite\.env`):

```env
# Database Connection
DATABASE_URL="mysql://YOUR_MYSQL_USERNAME:YOUR_MYSQL_PASSWORD@localhost:3306/departmental_data"

# JWT Secret (change this to a random string)
JWT_SECRET="your-super-secret-jwt-key-change-this-in-production"

# Server Port
PORT=4000
```

**Replace:**
- `YOUR_MYSQL_USERNAME` - Your MySQL username (usually `root`)
- `YOUR_MYSQL_PASSWORD` - Your MySQL password

**Example:**
```env
DATABASE_URL="mysql://root:mypassword@localhost:3306/departmental_data"
JWT_SECRET="dev-secret-key-12345"
PORT=4000
```

---

## ✅ Step 3: Install Dependencies

Open terminal in `C:\CollegeWebsite` and run:

```bash
# Install backend dependencies
npm install

# Install frontend dependencies
cd client
npm install
cd ..
```

---

## ✅ Step 4: Generate Prisma Client

Since you created tables manually, we need to generate Prisma client to match your database:

```bash
npx prisma generate
```

This reads your `prisma/schema.prisma` and generates the Prisma client.

---

## ✅ Step 5: Start the Application

### Option A: Start Both Backend and Frontend Together

```bash
npm run dev
```

This will start:
- Backend API: `http://localhost:4000`
- Frontend: `http://localhost:5173`

### Option B: Start Separately

**Terminal 1 (Backend):**
```bash
npm run dev:server
```

**Terminal 2 (Frontend):**
```bash
npm run dev:client
```

---

## ✅ Step 6: Test the Application

1. **Open browser:** `http://localhost:5173`

2. **Login with Admin:**
   - Email: `admin@example.com`
   - Password: `Admin@123`

3. **Test Features:**
   - View dashboard
   - Navigate to "Faculty Available" module
   - Try adding/editing records
   - Test "Save as Draft" and "Upload (Final)" buttons

4. **Login with Viewer:**
   - Email: `viewer@example.com`
   - Password: `Viewer@123`
   - Should see read-only view (no edit buttons)

---

## 🔧 Troubleshooting

### Error: "Cannot find module '@prisma/client'"
**Solution:** Run `npm install` in the root folder

### Error: "PrismaClient is not configured"
**Solution:** 
1. Check `.env` file exists and has correct `DATABASE_URL`
2. Run `npx prisma generate`

### Error: "Access denied for user"
**Solution:** 
- Check MySQL username/password in `.env`
- Verify MySQL server is running
- Test connection: `mysql -u YOUR_USERNAME -p`

### Error: "Table doesn't exist"
**Solution:** 
- Make sure you ran `database_schema.sql` successfully
- Check: `SHOW TABLES;` in MySQL

### Error: "Port 4000 already in use"
**Solution:** 
- Change `PORT=4001` in `.env`
- Or stop the process using port 4000

### Frontend can't connect to backend
**Solution:**
- Check `client/vite.config.js` has proxy configured
- Verify backend is running on port 4000
- Check browser console for CORS errors

---

## 📝 Quick Checklist

- [ ] Users table created
- [ ] Admin and Viewer users inserted
- [ ] All module tables created (`database_schema.sql`)
- [ ] Sample data inserted (`sample_data.sql`)
- [ ] `.env` file created with correct database URL
- [ ] Dependencies installed (`npm install` in root and `client`)
- [ ] Prisma client generated (`npx prisma generate`)
- [ ] Backend server starts without errors
- [ ] Frontend starts without errors
- [ ] Can login with admin credentials
- [ ] Can view and edit data

---

## 🎯 What's Next?

After everything is running:
1. Explore all modules in the dashboard
2. Test role-based permissions (Viewer vs Admin)
3. Test Draft vs Final status functionality
4. Add more modules following the same pattern
5. Customize UI/UX as needed
