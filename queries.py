# app/queries.py

from app.db_connection import get_connection


def get_students_in_course_by_lecturer(course_name, lecturer_name):
    query = """
    SELECT s.first_name, s.last_name, s.email
    FROM students s
    JOIN enrolled_courses ec ON s.student_id = ec.student_id
    JOIN courses c ON ec.course_id = c.course_id
    JOIN assigned_courses ac ON c.course_id = ac.course_id
    JOIN lecturers l ON ac.lecturer_id = l.lecturer_id
    WHERE c.course_name = %s
      AND l.first_name || ' ' || l.last_name = %s;
    """
    conn = get_connection()
    with conn:
        with conn.cursor() as cur:
            cur.execute(query, (course_name, lecturer_name))
            return cur.fetchall()


def get_final_year_high_achievers(threshold=70.0):
    query = """
    SELECT s.student_id, s.first_name, s.last_name, ROUND(AVG(ec.grade), 2) AS average_grade
    FROM students s
    JOIN enrolled_courses ec ON s.student_id = ec.student_id
    WHERE s.year_of_study = 4
    GROUP BY s.student_id, s.first_name, s.last_name
    HAVING AVG(ec.grade) > %s;
    """
    conn = get_connection()
    with conn:
        with conn.cursor() as cur:
            cur.execute(query, (threshold,))
            return cur.fetchall()


def get_students_not_enrolled():
    query = """
    SELECT s.first_name, s.last_name, s.email
    FROM students s
    LEFT JOIN enrolled_courses ec ON s.student_id = ec.student_id
    WHERE ec.course_id IS NULL;
    """
    conn = get_connection()
    with conn:
        with conn.cursor() as cur:
            cur.execute(query)
            return cur.fetchall()


def get_advisor_contact_for_student(student_id):
    query = """
    SELECT l.first_name, l.last_name, l.email
    FROM students s
    JOIN lecturers l ON s.advisor_id = l.lecturer_id
    WHERE s.student_id = %s;
    """
    conn = get_connection()
    with conn:
        with conn.cursor() as cur:
            cur.execute(query, (student_id,))
            return cur.fetchone()


def get_lecturers_by_research_area(keyword):
    query = """
    SELECT l.first_name, l.last_name, l.email
    FROM lecturers l
    WHERE EXISTS (
        SELECT 1
        FROM jsonb_array_elements_text(l.extra_info::jsonb -> 'areas_of_expertise') AS expertise
        WHERE expertise ILIKE %s
    );
    """
    conn = get_connection()
    with conn:
        with conn.cursor() as cur:
            cur.execute(query, (f"%{keyword}%",))
            return cur.fetchall()
