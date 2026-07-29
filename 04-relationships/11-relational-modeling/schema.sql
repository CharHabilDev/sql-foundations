-- relationships_db
-- Table persons
CREATE TABLE persons(
    id SERIAL,

    firstname VARCHAR(80) NOT NULL,

    lastname VARCHAR(80) NOT NULL,

    email VARCHAR(100) NOT NULL,

    birthdate DATE NOT NULL,
    
    gender CHAR(1) NOT NULL,

    CONSTRAINT pk_persons
        PRIMARY KEY (id),

    CONSTRAINT uq_persons_email
        UNIQUE (email)
);

-- Table passports
CREATE TABLE passports(
    id SERIAL,

    passport_number VARCHAR(20) NOT NULL,

    person_id INT,

    issue_date DATE NOT NULL,

    expired_at DATE NOT NULL,

    issuing_country VARCHAR(20) NOT NULL,

    CONSTRAINT pk_passports
        PRIMARY KEY (id),

    CONSTRAINT uq_passports_passport_number
        UNIQUE (passport_number),

    CONSTRAINT uq_passports_person_id
        UNIQUE (person_id),

    CONSTRAINT fk_passports_person
        FOREIGN KEY (person_id)
        REFERENCES persons(id)
);


-- Table publishers
CREATE TABLE publishers(
    id SERIAL,

    name VARCHAR(100) NOT NULL,

    address VARCHAR(150),

    phone_number VARCHAR(20) NOT NULL,

    created_at DATE NOT NULL 
        DEFAULT CURRENT_DATE,

    CONSTRAINT pk_publishers
        PRIMARY KEY (id)
);

-- Table books
CREATE TABLE books(
    id SERIAL,

    publisher_id INT NOT NULL,

    title VARCHAR(150) NOT NULL,

    isbn VARCHAR(17),

    publication_date DATE NOT NULL
        DEFAULT CURRENT_DATE,

    price NUMERIC(6,2) NOT NULL DEFAULT 0,

    description TEXT,

    CONSTRAINT pk_books
        PRIMARY KEY (id),

    CONSTRAINT fk_books_publisher
        FOREIGN KEY (publisher_id)
        REFERENCES publishers(id),

    CONSTRAINT uq_books_isbn
        UNIQUE (isbn),

    CONSTRAINT ck_books_price
        CHECK (price >= 0)
);


-- Table students
CREATE TABLE students(
    id SERIAL,

    matricule VARCHAR(20) NOT NULL,

    firstname VARCHAR(80) NOT NULL,

    lastname VARCHAR(80) NOT NULL,

    email VARCHAR(100) NOT NULL,

    birthdate DATE NOT NULL,

    enrolled_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    is_active BOOLEAN NOT NULL 
        DEFAULT TRUE,

    CONSTRAINT pk_students
        PRIMARY KEY (id),

    CONSTRAINT uq_students_matricule
        UNIQUE (matricule),
    
    CONSTRAINT uq_students_email
        UNIQUE (email)
);

-- Table courses
CREATE TABLE courses(
    id SERIAL,

    title VARCHAR(60) NOT NULL,

    description TEXT,

    CONSTRAINT pk_courses
        PRIMARY KEY (id)
);

-- Table enrollments
CREATE TABLE enrollments(
    id SERIAL,

    student_id INT NOT NULL,

    course_id INT NOT NULL,

    enrolled_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    grade NUMERIC(4,2) NOT NULL
        DEFAULT 0.00,

    CONSTRAINT pk_enrollments
        PRIMARY KEY (id),

    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id)
        REFERENCES students(id),

    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id)
        REFERENCES courses(id),

    CONSTRAINT uk_enrollments_grade
        CHECK (grade BETWEEN 0 AND 20),

    CONSTRAINT uq_student_course
        UNIQUE(student_id, course_id)
);


-- categories
CREATE TABLE categories(
    id SERIAL,

    name VARCHAR(100) NOT NULL,

    description TEXT,

    CONSTRAINT pk_categories
        PRIMARY KEY (id),
    
    CONSTRAINT uq_categories_name
        UNIQUE (name)
);

-- medicines
CREATE TABLE medicines(
    id SERIAL,

    name VARCHAR(100) NOT NULL,

    dosage VARCHAR(50) NOT NULL,

    price NUMERIC(8,2) NOT NULL,

    stock INT NOT NULL DEFAULT 0,

    category_id INT NOT NULL,

    CONSTRAINT pk_medicines
        PRIMARY KEY (id),

    CONSTRAINT fk_medicines_category
        FOREIGN KEY (category_id)
        REFERENCES categories(id),

    CONSTRAINT ck_medicines_price
        CHECK (price >= 0),

    CONSTRAINT ck_medicines_stock
        CHECK (stock >= 0)
);

-- suppliers
CREATE TABLE suppliers(
    id SERIAL,

    name VARCHAR(100) NOT NULL,
    
    phone_number VARCHAR(20),

    address VARCHAR(150),

    CONSTRAINT pk_suppliers
        PRIMARY KEY (id)
);