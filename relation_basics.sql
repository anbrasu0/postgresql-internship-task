CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

CREATE TABLE IF NOT EXISTS courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

CREATE TABLE IF NOT EXISTS enrollments (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id)
        REFERENCES students(student_id),
    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);

INSERT INTO departments VALUES
(1, 'Computer Science'),
(2, 'Electronics'),
(3, 'Information Technology');

INSERT INTO students VALUES
(101, 'Arun', 'arun@gmail.com', 1),
(102, 'Bala', 'bala@gmail.com', 2),
(103, 'Kumar', 'kumar@gmail.com', 3);

INSERT INTO courses VALUES
(201, 'Python Programming', 1),
(202, 'Digital Electronics', 2),
(203, 'Database Management', 3);

INSERT INTO enrollments VALUES
(101, 201),
(102, 202),
(103, 203);

SELECT * FROM departments;
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;

SELECT
    students.student_name,
    departments.department_name,
    courses.course_name
FROM enrollments
JOIN students
    ON enrollments.student_id = students.student_id
JOIN departments
    ON students.department_id = departments.department_id
JOIN courses
    ON enrollments.course_id = courses.course_id;



