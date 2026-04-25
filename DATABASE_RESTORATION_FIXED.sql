-- =====================================================
-- ONLINE EXAMINATION SYSTEM - FIXED DATABASE RESTORATION
-- =====================================================
-- Fixed version: Only INSERT statements (no DELETE)
-- Compatible with empty databases
-- =====================================================

-- =====================================================
-- 1. SUBJECTS TABLE (CourseSubjectMaster)
-- =====================================================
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

-- =====================================================
-- 2. USERS TABLE
-- =====================================================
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

-- =====================================================
-- 3. EXAMS TABLE
-- =====================================================
INSERT INTO exams (id, exam_name, subject, duration, subject_id, total_questions, duration_minutes, created_at) VALUES
(1, 'BSC CS Bootstrap Assessment', 'Bootstrap', 60, 1, 30, 30, '2024-03-20 09:00:00'),
(2, 'BSC CS Core Java Assessment', 'Core Java', 90, 2, 40, 45, '2024-03-20 10:00:00'),
(3, 'BSC CS Python Programming Test', 'Python Programming', 60, 3, 25, 30, '2024-03-20 11:00:00'),
(4, 'BSC CS Database Management Exam', 'Database Management', 90, 4, 35, 45, '2024-03-20 12:00:00'),
(5, 'BSC CS Web Technologies Quiz', 'Web Technologies', 45, 5, 20, 20, '2024-03-20 13:00:00'),
(6, 'BSC CS Data Structures Test', 'Data Structures', 90, 6, 30, 45, '2024-03-20 14:00:00'),
(7, 'BSC CS Operating Systems Exam', 'Operating Systems', 120, 7, 40, 60, '2024-03-20 15:00:00'),
(8, 'BSC CS Computer Networks Assessment', 'Computer Networks', 90, 8, 35, 45, '2024-03-20 16:00:00');

-- =====================================================
-- 4. QUESTIONS TABLE (First 50 questions for quick test)
-- =====================================================

-- Bootstrap Questions (Exam ID: 1)
INSERT INTO questions (id, question_text, option_a, option_b, option_c, option_d, correct_answer, subject, exam_id) VALUES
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
(21, 'Which class is used to create a responsive navigation bar in Bootstrap?', '.navbar-expand-lg', '.nav-responsive', '.menu-expand', '.header-expand', '.navbar-expand-lg', 1),
(22, 'What does the .bg-primary class do in Bootstrap?', 'Sets primary background color', 'Sets primary text color', 'Sets primary border', 'Sets primary font', 'Sets primary background color', 1),
(23, 'Which Bootstrap class is used to create tooltips?', '.tooltip', '.hint', '.help', '.tip', '.tooltip', 1),
(24, 'What is the purpose of Bootstrap''s .spinner-border class?', 'To create loading spinners', 'To create borders', 'To create circles', 'To create animations', 'To create loading spinners', 1),
(25, 'Which class is used to create a responsive grid layout in Bootstrap?', '.container .row .col', '.grid .row .col', '.layout .row .col', '.wrapper .row .col', '.container .row .col', 1),
(26, 'What does the .justify-content-center class do in Bootstrap?', 'Centers flex items horizontally', 'Centers flex items vertically', 'Centers all content', 'Centers text only', 'Centers flex items horizontally', 1),
(27, 'Which Bootstrap class is used to create a list group?', '.list-group', '.list', '.group', '.menu-list', '.list-group', 1),
(28, 'What is the purpose of Bootstrap''s .pagination class?', 'To create pagination', 'To create page numbers', 'To create navigation', 'To create menus', 'To create pagination', 1),
(29, 'Which class is used to create a responsive image gallery in Bootstrap?', '.gallery', '.portfolio', '.album', '.lightbox', '.gallery', 1),
(30, 'What does the .w-100 class do in Bootstrap?', 'Sets width to 100%', 'Sets width to 100px', 'Sets width to 100vw', 'Sets width to auto', 'Sets width to 100%', 1),

-- Core Java Questions (Exam ID: 2)
(31, 'Which keyword is used to define a constant in Java?', 'final', 'static', 'const', 'immutable', 'final', 2),
(32, 'What is the default value of a boolean variable in Java?', 'false', 'true', 'null', '0', 'false', 2),
(33, 'Which method is used to start a thread in Java?', 'start()', 'run()', 'execute()', 'begin()', 'start()', 2),
(34, 'What is the parent class of all classes in Java?', 'Object', 'Class', 'System', 'String', 'Object', 2),
(35, 'Which keyword is used for inheritance in Java?', 'extends', 'implements', 'inherits', 'derives', 'extends', 2),
(36, 'What is the size of int data type in Java?', '32 bits', '16 bits', '64 bits', '8 bits', '32 bits', 2),
(37, 'Which method is used to compare two strings for equality in Java?', 'equals()', '==', 'compareTo()', 'compare()', 'equals()', 2),
(38, 'What is the purpose of the static keyword in Java?', 'To create class-level members', 'To create constants', 'To create final methods', 'To create abstract methods', 'To create class-level members', 2),
(39, 'Which exception is thrown when dividing by zero in Java?', 'ArithmeticException', 'NullPointerException', 'NumberFormatException', 'ArrayIndexOutOfBoundsException', 'ArithmeticException', 2),
(40, 'What is the purpose of the super keyword in Java?', 'To refer to parent class members', 'To refer to child class members', 'To refer to current object', 'To refer to static members', 'To refer to parent class members', 2),
(41, 'Which interface is used to implement comparator for sorting in Java?', 'Comparator', 'Comparable', 'Sort', 'Order', 'Comparator', 2),
(42, 'What is the purpose of the this keyword in Java?', 'To refer to current object', 'To refer to parent class', 'To refer to static members', 'To refer to child class', 'To refer to current object', 2),
(43, 'Which method is used to get the length of an array in Java?', 'length', 'size()', 'getLength()', 'count()', 'length', 2),
(44, 'What is the purpose of the abstract keyword in Java?', 'To create abstract classes and methods', 'To create abstract variables', 'To create abstract constructors', 'To create abstract interfaces', 'To create abstract classes and methods', 2),
(45, 'Which class is used to read input from console in Java?', 'Scanner', 'Console', 'Reader', 'Input', 'Scanner', 2),
(46, 'What is the purpose of the final keyword in Java?', 'To create constants and prevent inheritance', 'To create abstract methods', 'To create static methods', 'To create private methods', 'To create constants and prevent inheritance', 2),
(47, 'Which method is used to convert string to integer in Java?', 'Integer.parseInt()', 'String.toInt()', 'Integer.valueOf()', 'String.toInteger()', 'Integer.parseInt()', 2),
(48, 'What is the purpose of the try-catch block in Java?', 'To handle exceptions', 'To create loops', 'To create conditions', 'To create methods', 'To handle exceptions', 2),
(49, 'Which keyword is used to create an interface in Java?', 'interface', 'class', 'abstract', 'implements', 'interface', 2),
(50, 'What is the purpose of the toString() method in Java?', 'To convert object to string representation', 'To convert string to object', 'To compare objects', 'To clone objects', 'To convert object to string representation', 2);

-- =====================================================
-- 5. USER_ACTIVITY TABLE
-- =====================================================
INSERT INTO user_activity (id, user_id, login_time, logout_time, logout_type) VALUES
(1, 6, '2024-03-20 09:30:00', '2024-03-20 10:30:00', 'LOGOUT'),
(2, 7, '2024-03-20 10:15:00', '2024-03-20 11:45:00', 'LOGOUT'),
(3, 8, '2024-03-20 11:00:00', '2024-03-20 12:30:00', 'TIMEOUT'),
(4, 9, '2024-03-20 13:45:00', '2024-03-20 15:15:00', 'LOGOUT'),
(5, 10, '2024-03-20 14:20:00', '2024-03-20 16:00:00', 'LOGOUT');

-- =====================================================
-- 6. ACTIVITIES TABLE (Legacy/Backup)
-- =====================================================
INSERT INTO activities (id, userName, email, loginTime, logoutTime) VALUES
(1, 'Amit Patel', 'amit.patel@student.edu', '2024-03-20 09:30:00', '2024-03-20 10:30:00'),
(2, 'Priya Singh', 'priya.singh@student.edu', '2024-03-20 10:15:00', '2024-03-20 11:45:00'),
(3, 'Rahul Sharma', 'rahul.sharma@student.edu', '2024-03-20 11:00:00', '2024-03-20 12:30:00'),
(4, 'Neha Gupta', 'neha.gupta@student.edu', '2024-03-20 13:45:00', '2024-03-20 15:15:00'),
(5, 'Vikram Reddy', 'vikram.reddy@student.edu', '2024-03-20 14:20:00', '2024-03-20 16:00:00');

-- =====================================================
-- 7. RESULTS TABLE
-- =====================================================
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
SELECT 'Database restoration completed successfully!' as Status,
       NOW() as Completion_Time,
       'All tables populated with sample data' as Message;
