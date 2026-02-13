-- ============================================
-- SAMPLE DATA FOR DEPARTMENTAL DATA MANAGEMENT
-- ============================================
-- NOTE: Assumes users table already has:
--   id=1: admin@example.com (ADMIN)
--   id=2: viewer@example.com (VIEWER)

USE departmental_data;

-- ============================================
-- 1. FACULTY AVAILABLE (Sample Data)
-- ============================================
INSERT INTO faculty_available (
  academic_year, faculty_name, year_of_joining, student_faculty_ratio, cadre_ratio,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('2024-25', 'Dr. John Smith', '2015', '15:1', '60:40', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'Dr. Sarah Johnson', '2018', '18:1', '55:45', 'DRAFT', 1, 1, NOW(), 1),
  ('2024-25', 'Prof. Michael Brown', '2012', '12:1', '65:35', 'FINAL', 1, 1, NOW(), 1),
  ('2023-24', 'Dr. Emily Davis', '2020', '20:1', '50:50', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'Dr. Robert Wilson', '2016', '16:1', '58:42', 'DRAFT', 1, 1, NOW(), 1);

-- ============================================
-- 2. BOS MEETINGS (Sample Data)
-- ============================================
INSERT INTO bos_meetings (
  academic_year, date_of_meeting, mom_link,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('2024-25', '2024-08-15', 'https://example.com/mom/bos-2024-08-15.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', '2024-09-20', 'https://example.com/mom/bos-2024-09-20.pdf', 'DRAFT', 1, 1, NOW(), 1),
  ('2023-24', '2024-03-10', 'https://example.com/mom/bos-2024-03-10.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', '2024-10-05', NULL, 'DRAFT', 1, 1, NOW(), 1);

-- ============================================
-- 3. PAC MEETINGS (Sample Data)
-- ============================================
INSERT INTO pac_meetings (
  academic_year, date_of_meeting, mom_link, other_documents_link,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('2024-25', '2024-08-20', 'https://example.com/mom/pac-2024-08-20.pdf', 'https://example.com/docs/pac-2024-08-20.zip', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', '2024-09-25', 'https://example.com/mom/pac-2024-09-25.pdf', NULL, 'DRAFT', 1, 1, NOW(), 1),
  ('2023-24', '2024-02-15', 'https://example.com/mom/pac-2024-02-15.pdf', 'https://example.com/docs/pac-2024-02-15.zip', 'FINAL', 1, 1, NOW(), 1);

-- ============================================
-- 4. COURSE COORDINATOR MEETINGS (Sample Data)
-- ============================================
INSERT INTO course_coordinator_meetings (
  academic_year, year_standard, semester, course_title, course_coordinator, date_of_meeting, mom_link,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('2024-25', 'Third Year', 'Odd', 'Database Management Systems', 'Dr. John Smith', '2024-08-10', 'https://example.com/mom/cc-dbms-2024-08-10.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'Second Year', 'Even', 'Data Structures', 'Dr. Sarah Johnson', '2024-09-15', 'https://example.com/mom/cc-ds-2024-09-15.pdf', 'DRAFT', 1, 1, NOW(), 1),
  ('2024-25', 'Final Year', 'Odd', 'Machine Learning', 'Prof. Michael Brown', '2024-08-25', NULL, 'DRAFT', 1, 1, NOW(), 1),
  ('2023-24', 'Third Year', 'Even', 'Web Technologies', 'Dr. Emily Davis', '2024-01-20', 'https://example.com/mom/cc-wt-2024-01-20.pdf', 'FINAL', 1, 1, NOW(), 1);

-- ============================================
-- 5. GROUP HEAD MEETINGS (Sample Data)
-- ============================================
INSERT INTO group_head_meetings (
  academic_year, date_of_meeting, mom_link,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('2024-25', '2024-08-01', 'https://example.com/mom/gh-2024-08-01.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', '2024-09-01', 'https://example.com/mom/gh-2024-09-01.pdf', 'DRAFT', 1, 1, NOW(), 1),
  ('2023-24', '2024-01-05', 'https://example.com/mom/gh-2024-01-05.pdf', 'FINAL', 1, 1, NOW(), 1);

-- ============================================
-- 6. DEPARTMENT DATA UPLOADS (Sample Data)
-- ============================================
INSERT INTO department_data_uploads (
  content_description, date_uploaded, document_link,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('Annual Report 2023-24', '2024-06-30', 'https://example.com/uploads/annual-report-2023-24.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('NAAC Documentation - Part 1', '2024-09-15', 'https://example.com/uploads/naac-part1.pdf', 'DRAFT', 1, 1, NOW(), 1),
  ('Faculty Performance Records', '2024-08-20', 'https://example.com/uploads/faculty-performance.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('Student Enrollment Data', '2024-09-01', NULL, 'DRAFT', 1, 1, NOW(), 1);

-- ============================================
-- 7. PHD RELATED DATA (Sample Data - Monthly)
-- ============================================
INSERT INTO phd_related_data (
  month, academic_year, registered_for_phd, phd_pursuing, phd_obtained_this_month,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('January', '2024-25', 2, 15, 0, 'FINAL', 1, 1, NOW(), 1),
  ('February', '2024-25', 1, 16, 1, 'FINAL', 1, 1, NOW(), 1),
  ('March', '2024-25', 3, 17, 0, 'DRAFT', 1, 1, NOW(), 1),
  ('April', '2024-25', 2, 18, 0, 'DRAFT', 1, 1, NOW(), 1),
  ('May', '2024-25', 1, 19, 1, 'FINAL', 1, 1, NOW(), 1),
  ('June', '2024-25', 2, 20, 0, 'DRAFT', 1, 1, NOW(), 1);

-- ============================================
-- 8. VISITING FACULTY (Sample Data)
-- ============================================
INSERT INTO visiting_faculty (
  name, organization, event, linkedin_profile_link, hours_spent, start_date, end_date, event_document_link,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('Dr. Rajesh Kumar', 'Tech Corp India', 'Advanced Algorithms Workshop', 'https://linkedin.com/in/rajesh-kumar', 50, '2024-08-01', '2024-08-10', 'https://example.com/docs/visiting-faculty-rajesh.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('Prof. Lisa Anderson', 'Global University', 'Machine Learning Guest Lecture', 'https://linkedin.com/in/lisa-anderson', 20, '2024-09-15', '2024-09-20', 'https://example.com/docs/visiting-faculty-lisa.pdf', 'DRAFT', 1, 1, NOW(), 1),
  ('Dr. Chen Wei', 'Asian Research Institute', 'Data Science Seminar', 'https://linkedin.com/in/chen-wei', 30, '2024-08-20', '2024-08-25', NULL, 'FINAL', 1, 1, NOW(), 1),
  ('Dr. Maria Garcia', 'European Tech Labs', 'Cloud Computing Workshop', 'https://linkedin.com/in/maria-garcia', 40, '2024-10-01', '2024-10-05', 'https://example.com/docs/visiting-faculty-maria.pdf', 'DRAFT', 1, 1, NOW(), 1);

-- ============================================
-- 9. STUDENT SUPPORT (Sample Data)
-- ============================================
INSERT INTO student_support (
  academic_year, year, semester, student_type, number_of_students, program_involved,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('2024-25', 'Second Year', 'Odd', 'Weak Students', 25, 'Remedial Classes', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'Second Year', 'Odd', 'Advanced / Fast Learners', 15, 'Advanced Programming Workshop', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'Third Year', 'Even', 'Weak Students', 20, 'Extra Tutoring Sessions', 'DRAFT', 1, 1, NOW(), 1),
  ('2024-25', 'Third Year', 'Even', 'Advanced / Fast Learners', 12, 'Research Project Mentorship', 'DRAFT', 1, 1, NOW(), 1),
  ('2023-24', 'Final Year', 'Odd', 'Weak Students', 18, 'Placement Preparation', 'FINAL', 1, 1, NOW(), 1);

-- ============================================
-- 10. VOCATIONAL COURSES (Sample Data)
-- ============================================
INSERT INTO vocational_courses (
  academic_year, year, semester, event_name, duration, facilitator, document_link,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('2024-25', 'Second Year', 'Odd', 'Web Development Bootcamp', '40 hours', 'Dr. John Smith', 'https://example.com/docs/voc-web-dev.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'Third Year', 'Even', 'Mobile App Development', '30 hours', 'Dr. Sarah Johnson', 'https://example.com/docs/voc-mobile-app.pdf', 'DRAFT', 1, 1, NOW(), 1),
  ('2024-25', 'Final Year', 'Odd', 'Cloud Computing Essentials', '35 hours', 'Prof. Michael Brown', NULL, 'DRAFT', 1, 1, NOW(), 1),
  ('2023-24', 'Second Year', 'Even', 'Python Programming', '25 hours', 'Dr. Emily Davis', 'https://example.com/docs/voc-python.pdf', 'FINAL', 1, 1, NOW(), 1);

-- ============================================
-- 11. VAC COURSES (Sample Data)
-- ============================================
INSERT INTO vac_courses (
  academic_year, year, semester, course_name, number_of_students, students_received_certificates,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('2024-25', 'Second Year', 'Odd', 'Digital Marketing', 45, 42, 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'Third Year', 'Even', 'Entrepreneurship Development', 38, 35, 'DRAFT', 1, 1, NOW(), 1),
  ('2024-25', 'Final Year', 'Odd', 'Professional Communication', 50, 48, 'FINAL', 1, 1, NOW(), 1),
  ('2023-24', 'Second Year', 'Even', 'Financial Literacy', 40, 38, 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'Third Year', 'Odd', 'Leadership Skills', 30, NULL, 'DRAFT', 1, 1, NOW(), 1);

-- ============================================
-- 12. SKILL DEVELOPMENT / GUEST LECTURES (Sample Data)
-- ============================================
INSERT INTO skill_development_guest_lectures (
  program_type, academic_year, year, semester, program_name, start_date, end_date, facilitator, is_certified, number_certified, document_link,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('Skill Development', '2024-25', 'Second Year', 'Odd', 'Full Stack Development', '2024-08-15', '2024-08-30', 'Dr. John Smith', 'Yes', 35, 'https://example.com/docs/skill-fullstack.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('Guest Lecture', '2024-25', 'Third Year', 'Even', 'AI in Industry', '2024-09-10', '2024-09-10', 'Dr. Rajesh Kumar', 'No', 0, 'https://example.com/docs/guest-ai.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('Skill Development', '2024-25', 'Final Year', 'Odd', 'Data Analytics', '2024-10-01', '2024-10-15', 'Dr. Sarah Johnson', 'Yes', 28, NULL, 'DRAFT', 1, 1, NOW(), 1),
  ('Guest Lecture', '2024-25', 'Second Year', 'Even', 'Cybersecurity Trends', '2024-09-20', '2024-09-20', 'Prof. Michael Brown', 'No', 0, 'https://example.com/docs/guest-cyber.pdf', 'DRAFT', 1, 1, NOW(), 1);

-- ============================================
-- 13. HACKATHONS & OTHER EVENTS (Sample Data)
-- ============================================
INSERT INTO hackathons_other_events (
  academic_year, event_type, event_name, date_conducted, number_of_students_participated, document_link,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('2024-25', 'Hackathon', 'CodeFest 2024', '2024-08-25', 120, 'https://example.com/docs/hackathon-codefest.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'Ideathon', 'Innovation Challenge', '2024-09-15', 80, 'https://example.com/docs/ideathon-innovation.pdf', 'DRAFT', 1, 1, NOW(), 1),
  ('2024-25', 'Poster Presentation', 'Research Showcase', '2024-09-30', 45, NULL, 'DRAFT', 1, 1, NOW(), 1),
  ('2024-25', 'Coding Competition', 'Algorithm Contest', '2024-08-10', 95, 'https://example.com/docs/coding-algorithm.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('2023-24', 'Hackathon', 'Tech Marathon 2024', '2024-03-20', 150, 'https://example.com/docs/hackathon-tech-marathon.pdf', 'FINAL', 1, 1, NOW(), 1);

-- ============================================
-- 14. STUDENT PARTICIPATION IN HACKATHONS (Sample Data)
-- ============================================
INSERT INTO student_participation_hackathons (
  academic_year, event_name, hosted_by, college_name, number_of_students_participated, number_of_students_awarded, document_link,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('2024-25', 'National Hackathon 2024', 'Others', 'IIT Delhi', 25, 5, 'https://example.com/docs/participation-national-hackathon.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'State Level Coding Contest', 'Others', 'NIT Mumbai', 18, 3, 'https://example.com/docs/participation-state-coding.pdf', 'DRAFT', 1, 1, NOW(), 1),
  ('2024-25', 'Internal Hackathon', 'Self', NULL, 120, 15, 'https://example.com/docs/participation-internal.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('2023-24', 'Inter-College Tech Fest', 'Others', 'University of Technology', 30, 8, 'https://example.com/docs/participation-inter-college.pdf', 'FINAL', 1, 1, NOW(), 1);

-- ============================================
-- 15. INDUSTRIAL VISITS (Sample Data)
-- ============================================
INSERT INTO industrial_visits (
  academic_year, year, semester, place_of_visit, visit_date, number_of_students, document_link,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('2024-25', 'Third Year', 'Odd', 'Microsoft India Development Center', '2024-08-20', 45, 'https://example.com/docs/visit-microsoft.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'Second Year', 'Even', 'Infosys Campus', '2024-09-10', 50, 'https://example.com/docs/visit-infosys.pdf', 'DRAFT', 1, 1, NOW(), 1),
  ('2024-25', 'Final Year', 'Odd', 'Google Cloud Office', '2024-09-25', 30, NULL, 'DRAFT', 1, 1, NOW(), 1),
  ('2023-24', 'Third Year', 'Even', 'TCS Innovation Lab', '2024-02-15', 40, 'https://example.com/docs/visit-tcs.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'Second Year', 'Odd', 'Amazon Web Services', '2024-08-30', 35, 'https://example.com/docs/visit-aws.pdf', 'FINAL', 1, 1, NOW(), 1);

-- ============================================
-- 16. PARTIAL DELIVERY (INDUSTRY / EXTERNAL FACULTY) (Sample Data)
-- ============================================
INSERT INTO partial_delivery (
  academic_year, year, semester, course, facilitator_name, qualification, organization, duration_hours, start_date, end_date, document_link,
  status, created_by_id, updated_by_id, last_edited_at, last_edited_by_id
) VALUES
  ('2024-25', 'Third Year', 'Odd', 'Cloud Computing', 'Mr. Ramesh Patel', 'M.Tech, Cloud Architect', 'AWS India', 20, '2024-08-15', '2024-08-25', 'https://example.com/docs/partial-cloud.pdf', 'FINAL', 1, 1, NOW(), 1),
  ('2024-25', 'Final Year', 'Even', 'DevOps Practices', 'Ms. Priya Sharma', 'B.Tech, Senior DevOps Engineer', 'Microsoft', 15, '2024-09-05', '2024-09-12', 'https://example.com/docs/partial-devops.pdf', 'DRAFT', 1, 1, NOW(), 1),
  ('2024-25', 'Second Year', 'Odd', 'UI/UX Design', 'Dr. Anjali Mehta', 'Ph.D, Design Lead', 'Adobe Systems', 25, '2024-08-20', '2024-09-05', NULL, 'DRAFT', 1, 1, NOW(), 1),
  ('2023-24', 'Third Year', 'Even', 'Blockchain Technology', 'Mr. Vikram Singh', 'M.Tech, Blockchain Expert', 'IBM India', 30, '2024-01-10', '2024-01-25', 'https://example.com/docs/partial-blockchain.pdf', 'FINAL', 1, 1, NOW(), 1);
