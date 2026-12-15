CREATE DATABASE IF NOT EXISTS web_assignments;
USE web_assignments;

CREATE TABLE IF NOT EXISTS jsp_users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(80) NOT NULL UNIQUE,
    password_hash VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

-- Optional test users should be registered through Register.jsp so passwords are hashed.
