-- ================================
-- Smart Feedback Platform Database
-- ================================

CREATE DATABASE IF NOT EXISTS smart_feedback_platform;
USE smart_feedback_platform;
drop database smart_feedback_platform;

-- ================================
-- USERS
-- ================================
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================================
-- FEEDBACK FORMS
-- ================================
CREATE TABLE feedback_forms (
    form_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    created_by INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(user_id)
        ON DELETE CASCADE
);

-- ================================
-- FORM QUESTIONS
-- ================================
CREATE TABLE form_questions (
    question_id INT AUTO_INCREMENT PRIMARY KEY,
    form_id INT NOT NULL,
    question_text VARCHAR(300) NOT NULL,
    question_type ENUM('TEXT', 'RATING', 'YES_NO') NOT NULL,
    FOREIGN KEY (form_id) REFERENCES feedback_forms(form_id)
        ON DELETE CASCADE
);

-- ================================
-- FEEDBACK RESPONSES
-- ================================
CREATE TABLE feedback_responses (
    response_id INT AUTO_INCREMENT PRIMARY KEY,
    form_id INT NOT NULL,
    user_id INT NOT NULL,
    sentiment ENUM('POSITIVE', 'NEGATIVE', 'NEUTRAL'),
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (form_id) REFERENCES feedback_forms(form_id)
        ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE CASCADE
);

-- ================================
-- RESPONSE ANSWERS
-- ================================
CREATE TABLE response_answers (
    answer_id INT AUTO_INCREMENT PRIMARY KEY,
    response_id INT NOT NULL,
    question_id INT NOT NULL,
    answer_text TEXT,
    FOREIGN KEY (response_id) REFERENCES feedback_responses(response_id)
        ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES form_questions(question_id)
        ON DELETE CASCADE
);

-- ================================
-- SENTIMENT KEYWORDS
-- ================================
CREATE TABLE sentiment_keywords (
    keyword_id INT AUTO_INCREMENT PRIMARY KEY,
    keyword VARCHAR(50) NOT NULL,
    sentiment ENUM('POSITIVE', 'NEGATIVE') NOT NULL
);

-- ================================
-- DEFAULT SENTIMENT DATA
-- ================================
INSERT INTO sentiment_keywords (keyword, sentiment) VALUES
('good', 'POSITIVE'),
('great', 'POSITIVE'),
('excellent', 'POSITIVE'),
('amazing', 'POSITIVE'),
('bad', 'NEGATIVE'),
('poor', 'NEGATIVE'),
('worst', 'NEGATIVE');

SHOW TABLES;






