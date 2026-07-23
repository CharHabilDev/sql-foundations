-- Table students
CREATE TABLE students(
    id SERIAL PRIMARY KEY,
    firstname VARCHAR(100) NOT NULL,
    lastname VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    birth_date DATE NOT NULL,
    enrolled_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    average_grade NUMERIC(4,2) 
        DEFAULT 0.00 
        CONSTRAINT ck_students_average_grade
        CHECK (average_grade BETWEEN 0 AND 20),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    phone_number VARCHAR(20)
);


-- Table teachers
CREATE TABLE teachers(
    id SERIAL PRIMARY KEY,
    firstname VARCHAR(100) NOT NULL,
    lastname VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    birth_date DATE NOT NULL,
    hired_at DATE NOT NULL DEFAULT CURRENT_DATE,
    subject VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);


-- Table classrooms
CREATE TABLE classrooms(
    id SERIAL PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    capacity SMALLINT 
        NOT NULL 
        CONSTRAINT ck_classrooms_capacity
        CHECK (capacity > 0)
);