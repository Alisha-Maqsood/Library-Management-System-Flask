-- MySQL CREATE TABLE script for Library Management System
-- Adjust database name, user and charset as needed

CREATE DATABASE IF NOT EXISTS library_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE library_db;

-- Books
CREATE TABLE IF NOT EXISTS book (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  author VARCHAR(255) NOT NULL,
  isbn VARCHAR(64) UNIQUE,
  copies_total INT DEFAULT 1,
  copies_available INT DEFAULT 1,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Members
CREATE TABLE IF NOT EXISTS member (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) UNIQUE,
  joined_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Categories
CREATE TABLE IF NOT EXISTS category (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(128) NOT NULL UNIQUE
);

-- Issues
CREATE TABLE IF NOT EXISTS issue (
  id INT AUTO_INCREMENT PRIMARY KEY,
  book_id INT NOT NULL,
  member_id INT NOT NULL,
  issue_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  due_date DATETIME,
  returned BOOLEAN DEFAULT FALSE,
  FOREIGN KEY (book_id) REFERENCES book(id) ON DELETE CASCADE,
  FOREIGN KEY (member_id) REFERENCES member(id) ON DELETE CASCADE
);

-- Returns (records of returns and fines)
CREATE TABLE IF NOT EXISTS returns (
  id INT AUTO_INCREMENT PRIMARY KEY,
  issue_id INT NOT NULL,
  return_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  fine_amount DECIMAL(10,2) DEFAULT 0.00,
  FOREIGN KEY (issue_id) REFERENCES issue(id) ON DELETE CASCADE
);

-- Reservations
CREATE TABLE IF NOT EXISTS reservation (
  id INT AUTO_INCREMENT PRIMARY KEY,
  book_id INT NOT NULL,
  member_id INT NOT NULL,
  reserved_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  fulfilled BOOLEAN DEFAULT FALSE,
  FOREIGN KEY (book_id) REFERENCES book(id) ON DELETE CASCADE,
  FOREIGN KEY (member_id) REFERENCES member(id) ON DELETE CASCADE
);

-- Admins
CREATE TABLE IF NOT EXISTS admin (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(128) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL
);

-- Sample data
INSERT INTO category (name) VALUES ('Fiction'), ('Non-Fiction'), ('Science'), ('History')
  ON DUPLICATE KEY UPDATE name = name;
-- Insert a set of textbooks focused on local departments / classes
INSERT INTO book (title, author, isbn, copies_total, copies_available) VALUES
('Programming Fundamentals - BS-CS 1st Year', 'Dept. of CS', 'PK0001', 5,5),
('Introduction to Computing - BS-IT 1st Year', 'Dept. of IT', 'PK0002', 4,4),
('Data Structures - BS-CS 2nd Year', 'Dr. Aslam', 'PK0003', 5,5),
('Algorithms - BS-CS 2nd Year', 'Dr. Ahmed', 'PK0004', 4,4),
('Database Systems - BS-IT 2nd Year', 'Prof. Khan', 'PK0005', 6,6),
('Operating Systems - BS-CS 3rd Year', 'M. Iqbal', 'PK0006', 3,3),
('Computer Networks - BS-SE 3rd Year', 'S. Ali', 'PK0007', 4,4),
('Software Engineering - BS-SE 2nd Year', 'N. Hussain', 'PK0008', 4,4),
('Web Development - BS-IT 2nd Year', 'R. Shah', 'PK0009', 5,5),
('Object Oriented Programming - BS-CS 1st Year', 'Z. Malik', 'PK0010', 6,6),
('Discrete Mathematics - 1st Year', 'Prof. Saeed', 'PK0011', 5,5),
('Introduction to Electronics - 1st Year', 'M. Yousaf', 'PK0012', 3,3),
('Calculus I - 1st Year', 'A. Raza', 'PK0013', 6,6),
('Calculus II - 2nd Year', 'S. Farooq', 'PK0014', 5,5),
('Linear Algebra - BS-CS', 'T. Khan', 'PK0015', 4,4),
('Software Testing - BS-SE', 'L. Qureshi', 'PK0016', 3,3),
('Mobile App Development - BS-IT', 'F. Ahmed', 'PK0017', 4,4),
('Human Computer Interaction - BS-SE', 'R. Khan', 'PK0018', 2,2),
('Artificial Intelligence - BS-CS', 'A. Siddiqui', 'PK0019', 3,3),
('Machine Learning - BS-CS', 'H. Raza', 'PK0020', 4,4),
('Digital Logic Design - BS-CS', 'K. Nawaz', 'PK0021', 3,3),
('Principles of Programming Languages - BS-CS', 'M. Bilal', 'PK0022', 2,2),
('Computer Graphics - BS-CS', 'S. Farhan', 'PK0023', 2,2),
('Compiler Design - BS-CS', 'N. Iqbal', 'PK0024', 2,2),
('Information Security - BS-IT', 'I. Khan', 'PK0025', 3,3),
('Embedded Systems - BS-SE', 'J. Ali', 'PK0026', 2,2),
('Principles of Management - 1st Year', 'H. Ahmed', 'PK0027', 5,5),
('Communication Skills - 1st Year', 'A. Saeed', 'PK0028', 6,6),
('Ethics in Computing - BS-CS', 'Z. Rehman', 'PK0029', 3,3),
('Research Methods - BS-CS', 'Dr. Naveed', 'PK0030', 3,3),
('Numerical Methods - BS-IT', 'S. Tariq', 'PK0031', 2,2),
('Software Project Management - BS-SE', 'M. Usman', 'PK0032', 3,3),
('Cloud Computing - BS-IT', 'A. Javed', 'PK0033', 4,4),
('Big Data Analytics - BS-CS', 'R. Zafar', 'PK0034', 2,2),
('Network Security - BS-IT', 'F. Khan', 'PK0035', 3,3),
('Cryptography - BS-CS', 'S. Mir', 'PK0036', 2,2),
('Project Work Compendium - BS-SE', 'Team', 'PK0037', 4,4),
('Advanced Database Systems - BS-CS', 'G. Abbas', 'PK0038', 2,2),
('Probability & Statistics - 1st Year', 'R. Iqbal', 'PK0039', 5,5),
('Numerical Analysis - 2nd Year', 'A. Mir', 'PK0040', 2,2),
('Principles of Accounting - 1st Year', 'K. Liaqat', 'PK0041', 3,3),
('Business Communication - 1st Year', 'S. Anwar', 'PK0042', 4,4),
('Internet of Things - BS-IT', 'T. Shah', 'PK0043', 2,2),
('Data Mining - BS-CS', 'M. Salman', 'PK0044', 3,3),
('Numerical Computing with Python - BS-CS', 'Z. Ali', 'PK0045', 3,3),
('Linux Administration - BS-IT', 'R. Ahmed', 'PK0046', 3,3),
('Advanced Algorithms - BS-CS', 'A. Farhan', 'PK0047', 2,2),
('Software Architecture - BS-SE', 'M. Sharif', 'PK0048', 2,2),
('Capstone Project Guide - Final Year', 'Department', 'PK0049', 6,6),
('Career Guidance for IT Students', 'Counselor', 'PK0050', 5,5)
ON DUPLICATE KEY UPDATE title = title;

-- Insert 50 sample members (Pakistani names)
INSERT INTO member (name, email) VALUES
('Ali Khan', 'ali.khan1@example.com'),
('Ahmed Raza', 'ahmed.raza@example.com'),
('Ayesha Khan', 'ayesha.khan@example.com'),
('Fatima Tariq', 'fatima.tariq@example.com'),
('Hassan Ali', 'hassan.ali@example.com'),
('Hina Iqbal', 'hina.iqbal@example.com'),
('Imran Siddiqui', 'imran.siddiqui@example.com'),
('Javed Akhtar', 'javed.akhtar@example.com'),
('Khadija Malik', 'khadija.malik@example.com'),
('Liaquat Ali', 'liaquat.ali@example.com'),
('Maria Khan', 'maria.khan@example.com'),
('Mohammad Aslam', 'mohammad.aslam@example.com'),
('Muhammad Usman', 'muhammad.usman@example.com'),
('Naveed Shah', 'naveed.shah@example.com'),
('Nida Rehman', 'nida.rehman@example.com'),
('Omer Farooq', 'omer.farooq@example.com'),
('Rabia Anwar', 'rabia.anwar@example.com'),
('Sana Qureshi', 'sana.qureshi@example.com'),
('Sarwar Khan', 'sarwar.khan@example.com'),
('Sohail Ahmed', 'sohail.ahmed@example.com'),
('Saba Javed', 'saba.javed@example.com'),
('Tahira Hussain', 'tahira.hussain@example.com'),
('Usama Shah', 'usama.shah@example.com'),
('Uzma Khan', 'uzma.khan@example.com'),
('Waqas Mir', 'waqas.mir@example.com'),
('Yasir Ali', 'yasir.ali@example.com'),
('Zara Nawaz', 'zara.nawaz@example.com'),
('Zubair Khan', 'zubair.khan@example.com'),
('Asma Rafiq', 'asma.rafiq@example.com'),
('Bilal Ahmed', 'bilal.ahmed@example.com'),
('Daniyal Shah', 'daniyal.shah@example.com'),
('Esha Khan', 'esha.khan@example.com'),
('Fawad Iqbal', 'fawad.iqbal@example.com'),
('Gulzar Hussain', 'gulzar.hussain@example.com'),
('Hamza Tariq', 'hamza.tariq@example.com'),
('Irfan Siddiqui', 'irfan.siddiqui@example.com'),
('Jamal Khan', 'jamal.khan@example.com'),
('Kiran Ahmed', 'kiran.ahmed@example.com'),
('Lubna Shah', 'lubna.shah@example.com'),
('Muneeb Ali', 'muneeb.ali@example.com'),
('Noman Riaz', 'noman.riaz@example.com'),
('Parveen Akhtar', 'parveen.akhtar@example.com'),
('Qasim Noor', 'qasim.noor@example.com'),
('Rameez Khan', 'rameez.khan@example.com'),
('Samar Iqbal', 'samar.iqbal@example.com'),
('Tahir Latif', 'tahir.latif@example.com'),
('Ulfat Begum', 'ulfat.begum@example.com')
ON DUPLICATE KEY UPDATE name = name;

-- Create an example admin (password should be hashed in real deployments)
INSERT INTO admin (username, password_hash)
VALUES ('admin', '') -- Leave password blank; use CLI helper to set a secure password
ON DUPLICATE KEY UPDATE username = username;

-- Note: Use the helper to create or update the admin password securely:
-- python app.py --create-admin --username admin --password YourStrongPassword
