-- TABLE contacts
CREATE TABLE contacts(
    id SERIAL PRIMARY KEY,
    firstname VARCHAR(100) NOT NULL,
    lastname VARCHAR(100) NOT NULL,
    company VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- TABLE phones
CREATE TABLE phones(
    id SERIAL PRIMARY KEY,
    contact_id INT REFERENCES contacts(id),
    phone_number VARCHAR(20) UNIQUE NOT NULL,
    label VARCHAR(30)
);


-- TABLE emails
CREATE TABLE emails(
    id SERIAL PRIMARY KEY,
    contact_id INT REFERENCES contacts(id),
    email_address VARCHAR(150) UNIQUE NOT NULL,
    label VARCHAR(30)
);


-- TABLE groups
CREATE TABLE groups(
    id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- TABLE liaison contact_groups
CREATE TABLE contact_groups(
    contact_id INT REFERENCES contacts(id),
    group_id INT REFERENCES groups(id),
    PRIMARY KEY (contact_id, group_id)
)