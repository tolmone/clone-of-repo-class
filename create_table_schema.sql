DROP TABLE IF EXISTS 
    faculty,
	departments,
	non_academic_staff,
	programs,
	courses,
	lecturers,
	students,
	research_projects,
	organisations,
	registered_organisations,
	enrolled_courses,
    assigned_courses,
    research_team_members
CASCADE;

CREATE TABLE faculty (
	faculty_id INT PRIMARY KEY,
	name VARCHAR(100)
);

CREATE TABLE departments (
    dept_id        INT PRIMARY KEY,
    name           VARCHAR(100),
    faculty_id     INT,
    research_area  JSONB,
    CONSTRAINT fk_faculty 
		FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id)
);

CREATE TABLE non_academic_staff (
    staff_id     INT PRIMARY KEY,
    first_name   VARCHAR(50),
    last_name    VARCHAR(50),
    email        VARCHAR(100),
    job_title    VARCHAR(100),
    dept_id      INT,
    employ_type  VARCHAR(20),
    salary       NUMERIC,
    extra_info   JSONB,
    last_updated TIMESTAMP,
    created_date TIMESTAMP,
    CONSTRAINT fk_dept 
		FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE programs (
    prog_id        INT PRIMARY KEY,
    name           VARCHAR(100) NOT NULL,
    dept_id        INT,
    degree_award   VARCHAR(50),
    duration       INT,
    extra_info     JSONB,
    last_updated   TIMESTAMP,
    created_date   TIMESTAMP,

    CONSTRAINT fk_program_department
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE courses (
    course_id          INT PRIMARY KEY,
    course_code        VARCHAR(10),
    course_name        VARCHAR(100),
    description        TEXT,
    dept_id            INT,
    course_level       INT,
    credits            INT,
    start_date         DATE,
    end_date           DATE,
    learning_materials JSONB,
    last_updated       TIMESTAMP,
    created_date       TIMESTAMP,
    CONSTRAINT fk_course_dept 
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE lecturers (
    lecturer_id     INT PRIMARY KEY,
    first_name      VARCHAR(50),
    last_name       VARCHAR(50),
    email           VARCHAR(100),
    dept_id         INT,
    extra_info      JSONB,
    last_updated    TIMESTAMP,
    created_date    TIMESTAMP,
    CONSTRAINT fk_lecturer_dept 
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE students (
    student_id          INT PRIMARY KEY,
    first_name          VARCHAR(50),
    last_name           VARCHAR(50),
    contact_info        VARCHAR(100),
    date_of_birth       DATE,
    prog_id             INT,
	advisor_id          INT,
    year_of_study       INT,
    grad_status         VARCHAR(20),
    disciplinary_record JSONB,
    last_updated        TIMESTAMP,
    created_date        TIMESTAMP,
    CONSTRAINT fk_student_prog 
        FOREIGN KEY (prog_id) REFERENCES programs(prog_id),
	CONSTRAINT fk_student_advisor 
        FOREIGN KEY (advisor_id) REFERENCES lecturers(lecturer_id)
);

CREATE TABLE research_projects (
    project_id              INT PRIMARY KEY,
    project_title           VARCHAR(100),
    principal_investigator  INT,
    extra_info              JSONB,
    last_updated            TIMESTAMP,
    created_date            TIMESTAMP,
    CONSTRAINT fk_project_lecturer
        FOREIGN KEY (principal_investigator) REFERENCES lecturers(lecturer_id)
);

CREATE TABLE organisations (
    org_id  INT PRIMARY KEY,
    name    VARCHAR(50)
);


-- Junction table - Registered Organisations - composite PK
CREATE TABLE registered_organisations (
    org_id           INT,
    student_id       INT,
    registered_date  TIMESTAMP,
    PRIMARY KEY (org_id, student_id),
    CONSTRAINT fk_reg_org 
        FOREIGN KEY (org_id) REFERENCES organisations(org_id),
    CONSTRAINT fk_reg_student 
        FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- Junction table - Research Team Members - composite PK
CREATE TABLE research_team_members (
    project_id    INT,
    student_id    INT,
	last_updated  TIMESTAMP,
    created_date  TIMESTAMP,
    PRIMARY KEY (project_id, student_id),
    CONSTRAINT fk_rtm_project 
        FOREIGN KEY (project_id) REFERENCES research_projects(project_id),
    CONSTRAINT fk_rtm_student 
        FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- Junction table - Assigned courses to lecturers - composite PK
CREATE TABLE assigned_courses (
    course_id     INT,
    lecturer_id   INT,
    last_updated  TIMESTAMP,
    created_date  TIMESTAMP,
    PRIMARY KEY (course_id, lecturer_id),
    CONSTRAINT fk_ac_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT fk_ac_lecturer
        FOREIGN KEY (lecturer_id) REFERENCES lecturers(lecturer_id)
);

-- Junction table - Students enrolled in courses + grades - composite PK
CREATE TABLE enrolled_courses (
    course_id     INT,
    student_id    INT,
    grade         NUMERIC,
    last_updated  TIMESTAMP,
    created_date  TIMESTAMP,
    PRIMARY KEY (course_id, student_id),
    CONSTRAINT fk_ec_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT fk_ec_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- Function to update last_updated attribute in tables
CREATE OR REPLACE FUNCTION update_last_updated_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.last_updated = CURRENT_TIMESTAMP;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- last_updated trigger in programs
CREATE TRIGGER update_programs_last_updated
BEFORE UPDATE ON programs
FOR EACH ROW
EXECUTE FUNCTION update_last_updated_column();

-- last_updated trigger in courses
CREATE TRIGGER update_courses_last_updated
BEFORE UPDATE ON courses
FOR EACH ROW
EXECUTE FUNCTION update_last_updated_column();

-- last_updated trigger in students
CREATE TRIGGER update_students_last_updated
BEFORE UPDATE ON students
FOR EACH ROW
EXECUTE FUNCTION update_last_updated_column();

-- last_updated trigger in lecturers
CREATE TRIGGER update_lecturers_last_updated
BEFORE UPDATE ON lecturers
FOR EACH ROW
EXECUTE FUNCTION update_last_updated_column();

-- last_updated trigger in research_projects
CREATE TRIGGER update_research_projects_last_updated
BEFORE UPDATE ON research_projects
FOR EACH ROW
EXECUTE FUNCTION update_last_updated_column();

-- last_updated trigger in non_academic_staff
CREATE TRIGGER update_non_academic_staff_last_updated
BEFORE UPDATE ON non_academic_staff
FOR EACH ROW
EXECUTE FUNCTION update_last_updated_column();

-- last_updated trigger in enrolled_courses
CREATE TRIGGER update_enrolled_courses_last_updated
BEFORE UPDATE ON enrolled_courses
FOR EACH ROW
EXECUTE FUNCTION update_last_updated_column();

-- last_updated trigger in research_team_members
CREATE TRIGGER update_research_team_members_last_updated
BEFORE UPDATE ON research_team_members
FOR EACH ROW
EXECUTE FUNCTION update_last_updated_column();
