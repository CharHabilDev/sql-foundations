-- Table students
CREATE TABLE students(
    id SERIAL PRIMARY KEY,
    matricule VARCHAR(20) NOT NULL UNIQUE,
    firstname VARCHAR(80) NOT NULL,
    lastname VARCHAR(80) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    birthdate DATE NOT NULL,
    enrolled_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);


-- Table teachers
CREATE TABLE teachers(
    id SERIAL PRIMARY KEY,
    firstname VARCHAR(80) NOT NULL,
    lastname VARCHAR(80) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    hired_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

-- Table courses
CREATE TABLE courses(
    id SERIAL PRIMARY KEY,
    title VARCHAR(80) NOT NULL,
    teacher_id INT REFERENCES teachers(id)
);

-- Table grades
CREATE TABLE grades(
    id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(id),
    course_id INT REFERENCES courses(id),
    grade NUMERIC(4,2) 
        NOT NULL
        DEFAULT 0.00
        CONSTRAINT ck_grade_grade
        CHECK (grade BETWEEN 0 AND 20)
);