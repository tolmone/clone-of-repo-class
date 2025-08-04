from app.queries import get_students_in_course_by_lecturer

students = get_students_in_course_by_lecturer("Machine Learning", "Dr. Emily Ross")
for s in students:
    print(f"{s[0]} {s[1]} - {s[2]}")
