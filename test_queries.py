# tests/test_queries_pytest.py

import pytest
from app.queries import (
    get_students_in_course_by_lecturer,
    get_final_year_high_achievers,
    get_students_not_enrolled,
    get_advisor_contact_for_student,
    get_lecturers_by_research_area
)

def test_students_in_course_by_lecturer():
    results = get_students_in_course_by_lecturer("Machine Learning", "Dr. Emily Ross")
    assert isinstance(results, list)
    if results:
        assert isinstance(results[0], tuple)
        assert len(results[0]) == 3  # first_name, last_name, email

def test_final_year_high_achievers():
    results = get_final_year_high_achievers(70)
    assert isinstance(results, list)
    if results:
        assert len(results[0]) == 4  # student_id, first_name, last_name, avg_grade
        assert results[0][3] > 70

def test_students_not_enrolled():
    results = get_students_not_enrolled()
    assert isinstance(results, list)
    for row in results:
        assert len(row) == 3  # first_name, last_name, email

def test_advisor_contact_for_student():
    result = get_advisor_contact_for_student(1)
    assert isinstance(result, tuple)
    assert len(result) == 3  # first_name, last_name, email

def test_lecturers_by_research_area():
    results = get_lecturers_by_research_area("AI")
    assert isinstance(results, list)
    if results:
        assert isinstance(results[0], tuple)
        assert len(results[0]) == 3  # first_name, last_name, email
