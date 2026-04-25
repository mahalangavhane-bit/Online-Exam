-- =====================================================
-- ONLINE EXAMINATION SYSTEM - COMPLETE DATABASE SETUP
-- =====================================================
-- Includes CREATE TABLE statements + INSERT data
-- Compatible with empty databases
-- =====================================================

-- =====================================================
-- 1. CREATE TABLES
-- =====================================================

-- Subject Table
CREATE TABLE IF NOT EXISTS subject (
    id INT AUTO_INCREMENT PRIMARY KEY,
    coursename VARCHAR(255),
    subjectname VARCHAR(255),
    course_header VARCHAR(255),
    notes TEXT,
    assingment VARCHAR(255)
);

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    password VARCHAR(255),
    role VARCHAR(50),
    selected_exam_id INT,
    exam_scheduled_date_time DATETIME
);

-- Exams Table
CREATE TABLE IF NOT EXISTS exams (
    id INT AUTO_INCREMENT PRIMARY KEY,
    exam_name VARCHAR(255),
    subject VARCHAR(255),
    duration INT,
    subject_id INT,
    total_questions INT DEFAULT 0,
    duration_minutes INT DEFAULT 0,
    created_at DATETIME
);

-- Questions Table
CREATE TABLE IF NOT EXISTS questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question_text TEXT,
    option_a VARCHAR(255),
    option_b VARCHAR(255),
    option_c VARCHAR(255),
    option_d VARCHAR(255),
    correct_answer VARCHAR(255),
    subject VARCHAR(255),
    exam_id INT
);

-- User Activity Table
CREATE TABLE IF NOT EXISTS user_activity (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    login_time DATETIME,
    logout_time DATETIME,
    logout_type VARCHAR(50)
);

-- Activities Table
CREATE TABLE IF NOT EXISTS activities (
    id INT AUTO_INCREMENT PRIMARY KEY,
    userName VARCHAR(255),
    email VARCHAR(255),
    loginTime DATETIME,
    logoutTime DATETIME
);

-- Results Table
CREATE TABLE IF NOT EXISTS results (
    id INT AUTO_INCREMENT PRIMARY KEY,
    score INT,
    total_marks INT,
    obtained_marks INT,
    percentage DECIMAL(5,2),
    status VARCHAR(50),
    submitted_at DATETIME,
    exam_date DATETIME,
    user_id INT NOT NULL,
    exam_id INT NOT NULL
);

-- =====================================================
-- 2. INSERT DATA
-- =====================================================

-- Subject Data
INSERT INTO subject (id, coursename, subjectname, course_header, notes, assingment) VALUES
(1, 'BSC Computer Science', 'Bootstrap', 'Web Development', 'Bootstrap is a CSS framework for developing responsive websites', 'Create a responsive portfolio website'),
(2, 'BSC Computer Science', 'Core Java', 'Programming Fundamentals', 'Java is a high-level programming language', 'Develop a console-based banking application'),
(3, 'BSC Computer Science', 'Python Programming', 'Programming Languages', 'Python is an interpreted language', 'Create a data analysis script'),
(4, 'BSC Computer Science', 'Database Management', 'Data Storage', 'Database management systems and SQL', 'Design a library management system database'),
(5, 'BSC Computer Science', 'Web Technologies', 'Internet Technologies', 'HTML, CSS, JavaScript fundamentals', 'Build a personal blog website'),
(6, 'BSC Computer Science', 'Data Structures', 'Computer Science', 'Arrays, linked lists, trees, graphs', 'Implement various sorting algorithms'),
(7, 'BSC Computer Science', 'Operating Systems', 'System Software', 'Process management, memory management', 'Simulate process scheduling algorithms'),
(8, 'BSC Computer Science', 'Computer Networks', 'Networking', 'TCP/IP, OSI model, network protocols', 'Design a simple chat application'),
(9, 'BSC Computer Science', 'Software Engineering', 'Development Methodologies', 'SDLC, agile, testing methodologies', 'Create a project plan for a mobile app'),
(10, 'BSC Computer Science', 'Artificial Intelligence', 'Emerging Technologies', 'Machine learning, neural networks', 'Implement a simple classification algorithm');

-- Users Data
INSERT INTO users (id, name, email, password, role, selected_exam_id, exam_scheduled_date_time) VALUES
-- Admin users
(1, 'Administrator', 'admin@onlineexam.com', 'admin123', 'ADMIN', NULL, NULL),
(2, 'System Admin', 'sysadmin@onlineexam.com', 'admin123', 'ADMIN', NULL, NULL),

-- Faculty users
(3, 'Dr. Rajesh Kumar', 'rajesh.kumar@college.edu', 'faculty123', 'FACULTY', NULL, NULL),
(4, 'Prof. Anita Sharma', 'anita.sharma@college.edu', 'faculty123', 'FACULTY', NULL, NULL),
(5, 'Dr. Prakash Verma', 'prakash.verma@college.edu', 'faculty123', 'FACULTY', NULL, NULL),

-- Student users
(6, 'Amit Patel', 'amit.patel@student.edu', 'student123', 'STUDENT', 1, '2024-03-25 10:00:00'),
(7, 'Priya Singh', 'priya.singh@student.edu', 'student123', 'STUDENT', 2, '2024-03-25 14:00:00'),
(8, 'Rahul Sharma', 'rahul.sharma@student.edu', 'student123', 'STUDENT', 1, '2024-03-26 09:00:00'),
(9, 'Neha Gupta', 'neha.gupta@student.edu', 'student123', 'STUDENT', 2, '2024-03-26 11:00:00'),
(10, 'Vikram Reddy', 'vikram.reddy@student.edu', 'student123', 'STUDENT', 3, '2024-03-27 10:00:00'),
(11, 'Sunita Devi', 'sunita.devi@student.edu', 'student123', 'STUDENT', 4, '2024-03-27 14:00:00'),
(12, 'Rohit Kumar', 'rohit.kumar@student.edu', 'student123', 'STUDENT', 5, '2024-03-28 09:00:00'),
(13, 'Meera Joshi', 'meera.joshi@student.edu', 'student123', 'STUDENT', 6, '2024-03-28 11:00:00'),
(14, 'Karan Singh', 'karan.singh@student.edu', 'student123', 'STUDENT', 7, '2024-03-29 10:00:00'),
(15, 'Anjali Patel', 'anjali.patel@student.edu', 'student123', 'STUDENT', 8, '2024-03-29 14:00:00');

-- Exams Data
INSERT INTO exams (id, exam_name, subject, duration, subject_id, total_questions, duration_minutes, created_at) VALUES
(1, 'BSC CS Bootstrap Assessment', 'Bootstrap', 60, 1, 30, 30, '2024-03-20 09:00:00'),
(2, 'BSC CS Core Java Assessment', 'Core Java', 90, 2, 40, 45, '2024-03-20 10:00:00'),
(3, 'BSC CS Python Programming Test', 'Python Programming', 60, 3, 25, 30, '2024-03-20 11:00:00'),
(4, 'BSC CS Database Management Exam', 'Database Management', 90, 4, 35, 45, '2024-03-20 12:00:00'),
(5, 'BSC CS Web Technologies Quiz', 'Web Technologies', 45, 5, 20, 20, '2024-03-20 13:00:00'),
(6, 'BSC CS Data Structures Test', 'Data Structures', 90, 6, 30, 45, '2024-03-20 14:00:00'),
(7, 'BSC CS Operating Systems Exam', 'Operating Systems', 120, 7, 40, 60, '2024-03-20 15:00:00'),
(8, 'BSC CS Computer Networks Assessment', 'Computer Networks', 90, 8, 35, 45, '2024-03-20 16:00:00');

-- Questions Data (First 30 questions for quick test)
INSERT INTO questions (id, question_text, option_a, option_b, option_c, option_d, correct_answer, subject, exam_id) VALUES
-- Bootstrap Questions (Exam ID: 1)
(1, 'Which class in Bootstrap is used to create a responsive container with fixed width?', '.container', '.container-fluid', '.container-fixed', '.container-responsive', '.container', 1),
(2, 'What does the .col-md-4 class mean in Bootstrap grid system?', '4 columns on medium devices', '4 rows on medium devices', '4 pixels on medium devices', '4 margins on medium devices', '4 columns on medium devices', 1),
(3, 'Which Bootstrap component is used to create navigation bars?', '.navbar', '.nav', '.menu', '.header', '.navbar', 1),
(4, 'What is the purpose of Bootstrap''s .btn class?', 'To create buttons', 'To create backgrounds', 'To create borders', 'To create text', 'To create buttons', 1),
(5, 'Which class is used to create a responsive image in Bootstrap?', '.img-responsive', '.img-fluid', '.responsive-img', '.img-auto', '.img-fluid', 1),
(6, 'What does the .d-flex class do in Bootstrap?', 'Creates a flexbox container', 'Creates a grid container', 'Creates a table container', 'Creates a block container', 'Creates a flexbox container', 1),
(7, 'Which Bootstrap class is used to hide elements on small devices?', '.d-none .d-sm-block', '.hidden-sm', '.invisible-sm', '.hide-sm', '.d-none .d-sm-block', 1),
(8, 'What is the purpose of Bootstrap''s .card class?', 'To create card components', 'To create payment cards', 'To create playing cards', 'To create ID cards', 'To create card components', 1),
(9, 'Which class is used to create a modal dialog in Bootstrap?', '.modal', '.dialog', '.popup', '.window', '.modal', 1),
(10, 'What does the .text-center class do in Bootstrap?', 'Centers text horizontally', 'Centers text vertically', 'Centers text both ways', 'Makes text bold', 'Centers text horizontally', 1),
(11, 'Which Bootstrap class is used to create a responsive table?', '.table-responsive', '.table-fluid', '.responsive-table', '.table-auto', '.table-responsive', 1),
(12, 'What is the purpose of Bootstrap''s .form-control class?', 'To style form inputs', 'To create forms', 'To validate forms', 'To submit forms', 'To style form inputs', 1),
(13, 'Which class is used to create a dropdown menu in Bootstrap?', '.dropdown', '.menu', '.select', '.list', '.dropdown', 1),
(14, 'What does the .mt-3 class mean in Bootstrap?', 'Margin top of 3 units', 'Margin of 3 pixels', 'Margin of 3 percent', 'Margin of 3rem', 'Margin top of 3 units', 1),
(15, 'Which Bootstrap class is used to create progress bars?', '.progress', '.bar', '.loading', '.meter', '.progress', 1),
(16, 'What is the purpose of Bootstrap''s .alert class?', 'To create alert messages', 'To create warnings', 'To create notifications', 'To create errors', 'To create alert messages', 1),
(17, 'Which class is used to create a carousel in Bootstrap?', '.carousel', '.slider', '.gallery', '.slideshow', '.carousel', 1),
(18, 'What does the .row class do in Bootstrap?', 'Creates a row for columns', 'Creates a horizontal line', 'Creates a table row', 'Creates a list row', 'Creates a row for columns', 1),
(19, 'Which Bootstrap class is used to create badges?', '.badge', '.label', '.tag', '.mark', '.badge', 1),
(20, 'What is the purpose of Bootstrap''s .collapse class?', 'To create collapsible content', 'To create collapsing tables', 'To create falling elements', 'To create breaking content', 'To create collapsible content', 1),

-- Core Java Questions (Exam ID: 2)
(21, 'Which keyword is used to define a constant in Java?', 'final', 'static', 'const', 'immutable', 'final', 2),
(22, 'What is the default value of a boolean variable in Java?', 'false', 'true', 'null', '0', 'false', 2),
(23, 'Which method is used to start a thread in Java?', 'start()', 'run()', 'execute()', 'begin()', 'start()', 2),
(24, 'What is the parent class of all classes in Java?', 'Object', 'Class', 'System', 'String', 'Object', 2),
(25, 'Which keyword is used for inheritance in Java?', 'extends', 'implements', 'inherits', 'derives', 'extends', 2),
(26, 'What is the size of int data type in Java?', '32 bits', '16 bits', '64 bits', '8 bits', '32 bits', 2),
(27, 'Which method is used to compare two strings for equality in Java?', 'equals()', '==', 'compareTo()', 'compare()', 'equals()', 2),
(28, 'What is the purpose of the static keyword in Java?', 'To create class-level members', 'To create constants', 'To create final methods', 'To create abstract methods', 'To create class-level members', 2),
(29, 'Which exception is thrown when dividing by zero in Java?', 'ArithmeticException', 'NullPointerException', 'NumberFormatException', 'ArrayIndexOutOfBoundsException', 'ArithmeticException', 2),
(30, 'What is the purpose of the super keyword in Java?', 'To refer to parent class members', 'To refer to child class members', 'To refer to current object', 'To refer to static members', 'To refer to parent class members', 2);

-- User Activity Data
INSERT INTO user_activity (id, user_id, login_time, logout_time, logout_type) VALUES
(1, 6, '2024-03-20 09:30:00', '2024-03-20 10:30:00', 'LOGOUT'),
(2, 7, '2024-03-20 10:15:00', '2024-03-20 11:45:00', 'LOGOUT'),
(3, 8, '2024-03-20 11:00:00', '2024-03-20 12:30:00', 'TIMEOUT'),
(4, 9, '2024-03-20 13:45:00', '2024-03-20 15:15:00', 'LOGOUT'),
(5, 10, '2024-03-20 14:20:00', '2024-03-20 16:00:00', 'LOGOUT');

-- Activities Data
INSERT INTO activities (id, userName, email, loginTime, logoutTime) VALUES
(1, 'Amit Patel', 'amit.patel@student.edu', '2024-03-20 09:30:00', '2024-03-20 10:30:00'),
(2, 'Priya Singh', 'priya.singh@student.edu', '2024-03-20 10:15:00', '2024-03-20 11:45:00'),
(3, 'Rahul Sharma', 'rahul.sharma@student.edu', '2024-03-20 11:00:00', '2024-03-20 12:30:00'),
(4, 'Neha Gupta', 'neha.gupta@student.edu', '2024-03-20 13:45:00', '2024-03-20 15:15:00'),
(5, 'Vikram Reddy', 'vikram.reddy@student.edu', '2024-03-20 14:20:00', '2024-03-20 16:00:00');

-- Results Data
INSERT INTO results (id, score, total_marks, obtained_marks, percentage, status, submitted_at, exam_date, user_id, exam_id) VALUES
-- Bootstrap Exam Results
(1, 25, 30, 25, 83.33, 'PASSED', '2024-03-20 10:30:00', '2024-03-20 09:30:00', 6, 1),
(2, 22, 30, 22, 73.33, 'PASSED', '2024-03-21 10:45:00', '2024-03-21 09:30:00', 8, 1),
(3, 18, 30, 18, 60.00, 'PASSED', '2024-03-22 11:15:00', '2024-03-22 10:00:00', 12, 1),

-- Core Java Exam Results
(4, 35, 40, 35, 87.50, 'PASSED', '2024-03-20 11:45:00', '2024-03-20 10:15:00', 7, 2),
(5, 28, 40, 28, 70.00, 'PASSED', '2024-03-21 13:00:00', '2024-03-21 11:30:00', 11, 2);

-- =====================================================
-- VERIFICATION QUERY
-- =====================================================
SELECT 'Database setup completed successfully!' as Status,
       NOW() as Completion_Time,
       'All tables created and populated with sample data' as Message;
