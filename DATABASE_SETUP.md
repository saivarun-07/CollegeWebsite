# Database Setup Guide

## Step-by-Step Instructions to Create Tables and Insert Sample Data

### Prerequisites
- MySQL Server installed and running
- MySQL Workbench or MySQL Command Line Client access

---

## Step 1: Create Database

Open MySQL (Workbench or CLI) and run:

```sql
CREATE DATABASE departmental_data CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

---

## Step 2: Create Users Table and Insert Admin/Viewer Users

**2.1. Create Users Table:**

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

**2.2. Generate Password Hashes:**

You need to generate bcrypt hashes for passwords. Use Node.js:

```bash
node -e "const bcrypt = require('bcryptjs'); bcrypt.hash('Admin@123', 10).then(h => console.log('Admin hash:', h))"
node -e "const bcrypt = require('bcryptjs'); bcrypt.hash('Viewer@123', 10).then(h => console.log('Viewer hash:', h))"
```

**2.3. Insert Admin and Viewer Users:**

Replace `YOUR_ADMIN_HASH` and `YOUR_VIEWER_HASH` with the hashes from step 2.2:

```sql
USE departmental_data;

INSERT INTO users (email, name, password_hash, role)
VALUES
  ('admin@example.com', 'Admin User', 'YOUR_ADMIN_HASH', 'ADMIN'),
  ('viewer@example.com', 'Viewer User', 'YOUR_VIEWER_HASH', 'VIEWER');
```

**Example (if you use the passwords above):**
- Admin email: `admin@example.com`
- Admin password: `Admin@123`
- Viewer email: `viewer@example.com`
- Viewer password: `Viewer@123`

---

## Step 3: Create All Module Tables

Run the entire `database_schema.sql` file in MySQL:

**Option A: Using MySQL Workbench**
1. Open MySQL Workbench
2. File → Open SQL Script → Select `database_schema.sql`
3. Click "Execute" (⚡ icon)

**Option B: Using MySQL Command Line**
```bash
mysql -u your_username -p departmental_data < database_schema.sql
```

This will create all 17 tables:
1. `users` (already created in Step 2)
2. `faculty_available`
3. `bos_meetings`
4. `pac_meetings`
5. `course_coordinator_meetings`
6. `group_head_meetings`
7. `department_data_uploads`
8. `phd_related_data`
9. `visiting_faculty`
10. `student_support`
11. `vocational_courses`
12. `vac_courses`
13. `skill_development_guest_lectures`
14. `hackathons_other_events`
15. `student_participation_hackathons`
16. `industrial_visits`
17. `partial_delivery`

---

## Step 4: Insert Sample Data

Run the `sample_data.sql` file:

**Option A: Using MySQL Workbench**
1. File → Open SQL Script → Select `sample_data.sql`
2. Click "Execute"

**Option B: Using MySQL Command Line**
```bash
mysql -u your_username -p departmental_data < sample_data.sql
```

This will insert sample records into all tables with:
- Mix of `DRAFT` and `FINAL` status records
- All records created/edited by Admin user (id=1)
- Realistic sample data for testing

---

## Step 5: Verify Data

Check that data was inserted correctly:

```sql
USE departmental_data;

-- Check users
SELECT id, email, name, role FROM users;

-- Check sample tables
SELECT COUNT(*) as total FROM faculty_available;
SELECT COUNT(*) as total FROM bos_meetings;
SELECT COUNT(*) as total FROM phd_related_data;
-- ... etc

-- View sample records
SELECT * FROM faculty_available LIMIT 5;
SELECT * FROM bos_meetings LIMIT 5;
```

---

## Quick Reference: Table Names

| Module | Table Name |
|--------|------------|
| Faculty Available | `faculty_available` |
| BOS Meetings | `bos_meetings` |
| PAC Meetings | `pac_meetings` |
| Course Coordinator Meetings | `course_coordinator_meetings` |
| Group Head Meetings | `group_head_meetings` |
| Department Data Uploads | `department_data_uploads` |
| PhD Related Data | `phd_related_data` |
| Visiting Faculty | `visiting_faculty` |
| Student Support | `student_support` |
| Vocational Courses | `vocational_courses` |
| VAC Courses | `vac_courses` |
| Skill Development / Guest Lectures | `skill_development_guest_lectures` |
| Hackathons & Other Events | `hackathons_other_events` |
| Student Participation in Hackathons | `student_participation_hackathons` |
| Industrial Visits | `industrial_visits` |
| Partial Delivery | `partial_delivery` |

---

## Troubleshooting

**Error: Foreign key constraint fails**
- Make sure `users` table exists and has at least id=1 (Admin) and id=2 (Viewer)
- Run `SELECT * FROM users;` to verify

**Error: Table already exists**
- Drop the database and recreate: `DROP DATABASE departmental_data;` then start from Step 1

**Error: Invalid password hash**
- Make sure you generated bcrypt hashes correctly using Node.js
- The hash should start with `$2a$` or `$2b$`

---

## Next Steps

After database setup:
1. Update `.env` file with your MySQL connection string:
   ```
   DATABASE_URL="mysql://username:password@localhost:3306/departmental_data"
   ```

2. Run Prisma migrations (if using Prisma):
   ```bash
   npx prisma migrate dev
   npx prisma generate
   ```

3. Start your backend server and test login with:
   - Admin: `admin@example.com` / `Admin@123`
   - Viewer: `viewer@example.com` / `Viewer@123`
