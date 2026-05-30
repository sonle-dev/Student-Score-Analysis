CREATE DATABASE StudentScoreDB;
CREATE SCHEMA education;

CREATE TABLE education.students
(
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    major VARCHAR(50) NOT NULL
);

CREATE TABLE education.courses
(
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credit INT NOT NULL
);

CREATE TABLE education.enrollments
(
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    score NUMERIC(5,2) NOT NULL,
    CONSTRAINT fk_enrollments_students FOREIGN KEY(student_id) references education.students(student_id),
    CONSTRAINT fk_enrollments_courses FOREIGN KEY(course_id) references education.courses(course_id)
);

INSERT INTO education.students
(
    full_name,
    major
)
VALUES
    ('Nguyễn Văn A', 'Công nghệ thông tin'),
    ('Trần Thị B', 'Hệ thống thông tin'),
    ('Lê Văn C', 'Công nghệ thông tin'),
    ('Phạm Thị D', 'Khoa học máy tính');

INSERT INTO education.courses
(
    course_name,
    credit
)
VALUES
    ('Cơ sở dữ liệu', 3),
    ('Lập trình Java', 4),
    ('Mạng máy tính', 3),
    ('Phân tích thiết kế hệ thống', 3);

INSERT INTO education.enrollments
(
    student_id,
    course_id,
    score
)
VALUES
    (1, 1, 8.5),
    (1, 2, 7.5),
    (2, 1, 6.5),
    (2, 3, 7.0),
    (3, 2, 9.0),
    (3, 4, 8.0),
    (4, 1, 7.8),
    (4, 3, 8.2);


SELECT
    student_id,
    full_name,
    major
FROM education.students;

SELECT
    course_id,
    course_name,
    credit
FROM education.courses;

SELECT
    student_id,
    course_id,
    score
FROM education.enrollments;

SELECT
    s.full_name AS "Tên sinh viên",
    c.course_name AS "Môn học",
    e.score AS "Điểm"
FROM education.students AS s
         INNER JOIN education.enrollments AS e ON s.student_id = e.student_id
         INNER JOIN education.courses AS c  ON e.course_id = c.course_id
ORDER BY
    s.full_name ASC;

SELECT
    s.student_id,
    s.full_name,
    AVG(e.score) AS average_score,
    MAX(e.score) AS highest_score,
    MIN(e.score) AS lowest_score
FROM education.students AS s
         INNER JOIN education.enrollments AS e ON s.student_id = e.student_id
GROUP BY
    s.student_id,
    s.full_name
ORDER BY
    average_score DESC;

SELECT
    s.major,
    AVG(e.score) AS average_score
FROM education.students AS s
         INNER JOIN education.enrollments AS e ON s.student_id = e.student_id
GROUP BY
    s.major
HAVING
    AVG(e.score) > 7.5
ORDER BY
    average_score DESC;

SELECT
    s.full_name AS student_name,
    c.course_name AS course_name,
    c.credit AS credit,
    e.score AS score
FROM education.students AS s
         INNER JOIN education.enrollments AS e ON s.student_id = e.student_id
         INNER JOIN education.courses AS c ON e.course_id = c.course_id
ORDER BY
    s.full_name ASC,
    c.course_name ASC;

SELECT
    s.student_id,
    s.full_name,
    AVG(e.score) AS average_score
FROM education.students AS s
         INNER JOIN education.enrollments AS e ON s.student_id = e.student_id
GROUP BY
    s.student_id,
    s.full_name
HAVING
    AVG(e.score) >
    (
        SELECT
            AVG(score)
        FROM education.enrollments
    )
ORDER BY
    average_score DESC;