-- Create roles for the 3 users:
CREATE ROLE admin_role;
CREATE ROLE lecturer_role;
CREATE ROLE student_role;


-- Create users:
CREATE USER admin_user WITH PASSWORD 'admin123';
GRANT admin_role TO admin_user;

CREATE USER lecturer_user WITH PASSWORD 'lecturer123';
GRANT lecturer_role TO lecturer_user;

CREATE USER student_user WITH PASSWORD 'student123';
GRANT student_role TO student_user;


-- Admin role:
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_role;

-- Lecturer role
GRANT SELECT, UPDATE ON courses TO lecturer_role;
GRANT SELECT, INSERT, UPDATE ON research_projects, assigned_courses TO lecturer_role;

-- Student role
GRANT SELECT ON courses, enrolled_courses TO student_role;
GRANT INSERT ON enrolled_courses TO student_role;
