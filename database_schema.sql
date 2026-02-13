-- ============================================
-- MySQL Schema for Departmental Data Management
-- ============================================

USE departmental_data;

-- ============================================
-- 1. USERS TABLE (Already created, but here for reference)
-- ============================================
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(255) NOT NULL UNIQUE,
  name VARCHAR(255) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('VIEWER', 'EDITOR', 'ADMIN') NOT NULL DEFAULT 'VIEWER',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ============================================
-- 2. FACULTY AVAILABLE
-- ============================================
CREATE TABLE IF NOT EXISTS faculty_available (
  id INT AUTO_INCREMENT PRIMARY KEY,
  academic_year VARCHAR(20) NULL,
  faculty_name VARCHAR(255) NOT NULL,
  year_of_joining VARCHAR(10) NULL,
  student_faculty_ratio VARCHAR(50) NULL,
  cadre_ratio VARCHAR(50) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_faculty_available_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_faculty_available_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_faculty_available_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 3. BOS MEETINGS
-- ============================================
CREATE TABLE IF NOT EXISTS bos_meetings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  academic_year VARCHAR(20) NOT NULL,
  date_of_meeting DATE NOT NULL,
  mom_link VARCHAR(500) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_bos_meetings_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_bos_meetings_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_bos_meetings_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 4. PAC MEETINGS
-- ============================================
CREATE TABLE IF NOT EXISTS pac_meetings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  academic_year VARCHAR(20) NOT NULL,
  date_of_meeting DATE NOT NULL,
  mom_link VARCHAR(500) NULL,
  other_documents_link VARCHAR(500) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_pac_meetings_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_pac_meetings_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_pac_meetings_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 5. COURSE COORDINATOR MEETINGS
-- ============================================
CREATE TABLE IF NOT EXISTS course_coordinator_meetings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  academic_year VARCHAR(20) NOT NULL,
  year_standard VARCHAR(50) NULL,
  semester VARCHAR(50) NULL,
  course_title VARCHAR(255) NOT NULL,
  course_coordinator VARCHAR(255) NOT NULL,
  date_of_meeting DATE NOT NULL,
  mom_link VARCHAR(500) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_cc_meetings_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_cc_meetings_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_cc_meetings_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 6. GROUP HEAD MEETINGS
-- ============================================
CREATE TABLE IF NOT EXISTS group_head_meetings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  academic_year VARCHAR(20) NOT NULL,
  date_of_meeting DATE NOT NULL,
  mom_link VARCHAR(500) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_group_head_meetings_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_group_head_meetings_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_group_head_meetings_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 7. DEPARTMENT DATA UPLOADS
-- ============================================
CREATE TABLE IF NOT EXISTS department_data_uploads (
  id INT AUTO_INCREMENT PRIMARY KEY,
  content_description TEXT NOT NULL,
  date_uploaded DATE NOT NULL,
  document_link VARCHAR(500) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_dept_uploads_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_dept_uploads_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_dept_uploads_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 8. PHD RELATED DATA
-- ============================================
CREATE TABLE IF NOT EXISTS phd_related_data (
  id INT AUTO_INCREMENT PRIMARY KEY,
  month VARCHAR(20) NOT NULL,
  academic_year VARCHAR(20) NOT NULL,
  registered_for_phd INT DEFAULT 0,
  phd_pursuing INT DEFAULT 0,
  phd_obtained_this_month INT DEFAULT 0,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_phd_data_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_phd_data_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_phd_data_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 9. VISITING FACULTY
-- ============================================
CREATE TABLE IF NOT EXISTS visiting_faculty (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  organization VARCHAR(255) NOT NULL,
  event VARCHAR(255) NOT NULL,
  linkedin_profile_link VARCHAR(500) NULL,
  hours_spent INT NULL,
  start_date DATE NULL,
  end_date DATE NULL,
  event_document_link VARCHAR(500) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_visiting_faculty_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_visiting_faculty_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_visiting_faculty_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 10. STUDENT SUPPORT
-- ============================================
CREATE TABLE IF NOT EXISTS student_support (
  id INT AUTO_INCREMENT PRIMARY KEY,
  academic_year VARCHAR(20) NOT NULL,
  year VARCHAR(50) NULL,
  semester VARCHAR(50) NULL,
  student_type ENUM('Weak Students', 'Advanced / Fast Learners') NOT NULL,
  number_of_students INT NOT NULL,
  program_involved VARCHAR(255) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_student_support_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_student_support_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_student_support_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 11. VOCATIONAL COURSES
-- ============================================
CREATE TABLE IF NOT EXISTS vocational_courses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  academic_year VARCHAR(20) NOT NULL,
  year VARCHAR(50) NULL,
  semester VARCHAR(50) NULL,
  event_name VARCHAR(255) NOT NULL,
  duration VARCHAR(100) NULL,
  facilitator VARCHAR(255) NULL,
  document_link VARCHAR(500) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_vocational_courses_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_vocational_courses_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_vocational_courses_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 12. VAC COURSES
-- ============================================
CREATE TABLE IF NOT EXISTS vac_courses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  academic_year VARCHAR(20) NOT NULL,
  year VARCHAR(50) NULL,
  semester VARCHAR(50) NULL,
  course_name VARCHAR(255) NOT NULL,
  number_of_students INT DEFAULT 0,
  students_received_certificates INT DEFAULT 0,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_vac_courses_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_vac_courses_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_vac_courses_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 13. SKILL DEVELOPMENT / GUEST LECTURES
-- ============================================
CREATE TABLE IF NOT EXISTS skill_development_guest_lectures (
  id INT AUTO_INCREMENT PRIMARY KEY,
  program_type ENUM('Skill Development', 'Guest Lecture') NOT NULL,
  academic_year VARCHAR(20) NOT NULL,
  year VARCHAR(50) NULL,
  semester VARCHAR(50) NULL,
  program_name VARCHAR(255) NOT NULL,
  start_date DATE NULL,
  end_date DATE NULL,
  facilitator VARCHAR(255) NULL,
  is_certified ENUM('Yes', 'No') DEFAULT 'No',
  number_certified INT DEFAULT 0,
  document_link VARCHAR(500) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_skill_dev_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_skill_dev_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_skill_dev_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 14. HACKATHONS & OTHER EVENTS
-- ============================================
CREATE TABLE IF NOT EXISTS hackathons_other_events (
  id INT AUTO_INCREMENT PRIMARY KEY,
  academic_year VARCHAR(20) NOT NULL,
  event_type ENUM('Hackathon', 'Ideathon', 'Poster Presentation', 'Coding Competition', 'Others') NOT NULL,
  event_name VARCHAR(255) NOT NULL,
  date_conducted DATE NOT NULL,
  number_of_students_participated INT DEFAULT 0,
  document_link VARCHAR(500) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_hackathons_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_hackathons_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_hackathons_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 15. STUDENT PARTICIPATION IN HACKATHONS
-- ============================================
CREATE TABLE IF NOT EXISTS student_participation_hackathons (
  id INT AUTO_INCREMENT PRIMARY KEY,
  academic_year VARCHAR(20) NOT NULL,
  event_name VARCHAR(255) NOT NULL,
  hosted_by ENUM('Self', 'Others') NOT NULL,
  college_name VARCHAR(255) NULL,
  number_of_students_participated INT DEFAULT 0,
  number_of_students_awarded INT DEFAULT 0,
  document_link VARCHAR(500) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_student_hackathons_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_student_hackathons_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_student_hackathons_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 16. INDUSTRIAL VISITS
-- ============================================
CREATE TABLE IF NOT EXISTS industrial_visits (
  id INT AUTO_INCREMENT PRIMARY KEY,
  academic_year VARCHAR(20) NOT NULL,
  year VARCHAR(50) NULL,
  semester VARCHAR(50) NULL,
  place_of_visit VARCHAR(255) NOT NULL,
  visit_date DATE NOT NULL,
  number_of_students INT DEFAULT 0,
  document_link VARCHAR(500) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_industrial_visits_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_industrial_visits_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_industrial_visits_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);

-- ============================================
-- 17. PARTIAL DELIVERY (INDUSTRY / EXTERNAL FACULTY)
-- ============================================
CREATE TABLE IF NOT EXISTS partial_delivery (
  id INT AUTO_INCREMENT PRIMARY KEY,
  academic_year VARCHAR(20) NOT NULL,
  year VARCHAR(50) NULL,
  semester VARCHAR(50) NULL,
  course VARCHAR(255) NOT NULL,
  facilitator_name VARCHAR(255) NOT NULL,
  qualification VARCHAR(255) NULL,
  organization VARCHAR(255) NULL,
  duration_hours INT NULL,
  start_date DATE NULL,
  end_date DATE NULL,
  document_link VARCHAR(500) NULL,

  status ENUM('DRAFT','FINAL') NOT NULL DEFAULT 'DRAFT',
  created_by_id INT NOT NULL,
  updated_by_id INT NOT NULL,
  last_edited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_edited_by_id INT NULL,

  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_partial_delivery_created_by FOREIGN KEY (created_by_id) REFERENCES users(id),
  CONSTRAINT fk_partial_delivery_updated_by FOREIGN KEY (updated_by_id) REFERENCES users(id),
  CONSTRAINT fk_partial_delivery_last_edited_by FOREIGN KEY (last_edited_by_id) REFERENCES users(id)
);
