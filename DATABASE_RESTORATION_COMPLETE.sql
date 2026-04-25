-- =====================================================
-- ONLINE EXAMINATION SYSTEM - COMPLETE DATABASE RESTORATION
-- =====================================================
-- Generated based on entity models analysis
-- Compatible with MySQL/MariaDB
-- =====================================================

-- Clear existing data (in correct order to avoid foreign key constraints)
SET FOREIGN_KEY_CHECKS = 0;
DELETE FROM results;
DELETE FROM user_activity;
DELETE FROM activities;
DELETE FROM questions;
DELETE FROM exams;
DELETE FROM users;
DELETE FROM subject;
SET FOREIGN_KEY_CHECKS = 1;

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
-- 4. QUESTIONS TABLE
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
(50, 'What is the purpose of the toString() method in Java?', 'To convert object to string representation', 'To convert string to object', 'To compare objects', 'To clone objects', 'To convert object to string representation', 2),
(51, 'Which class is used to work with dates in Java?', 'LocalDate', 'Date', 'Calendar', 'DateTime', 'LocalDate', 2),
(52, 'What is the purpose of the private keyword in Java?', 'To restrict access to class members', 'To create public methods', 'To create static methods', 'To create abstract methods', 'To restrict access to class members', 2),
(53, 'Which method is used to add elements to ArrayList in Java?', 'add()', 'insert()', 'push()', 'append()', 'add()', 2),
(54, 'What is the purpose of the public keyword in Java?', 'To allow access from anywhere', 'To restrict access to package', 'To restrict access to class', 'To restrict access to subclass', 'To allow access from anywhere', 2),
(55, 'Which class is used to work with files in Java?', 'File', 'FileReader', 'FileWriter', 'FileStream', 'File', 2),
(56, 'What is the purpose of the protected keyword in Java?', 'To allow access within package and subclass', 'To allow access anywhere', 'To restrict access to class', 'To allow access only in package', 'To allow access within package and subclass', 2),
(57, 'Which method is used to remove elements from ArrayList in Java?', 'remove()', 'delete()', 'pop()', 'erase()', 'remove()', 2),
(58, 'What is the purpose of the synchronized keyword in Java?', 'To provide thread safety', 'To create static methods', 'To create abstract methods', 'To create final methods', 'To provide thread safety', 2),
(59, 'Which class is used to work with regular expressions in Java?', 'Pattern', 'Regex', 'Expression', 'Match', 'Pattern', 2),
(60, 'What is the purpose of the volatile keyword in Java?', 'To ensure visibility of variables across threads', 'To create constants', 'To create static methods', 'To create abstract methods', 'To ensure visibility of variables across threads', 2),
(61, 'Which method is used to get the size of ArrayList in Java?', 'size()', 'length()', 'getSize()', 'count()', 'size()', 2),
(62, 'What is the purpose of the transient keyword in Java?', 'To exclude fields from serialization', 'To create constants', 'To create static methods', 'To create abstract methods', 'To exclude fields from serialization', 2),
(63, 'Which class is used to work with JSON in Java?', 'JSONObject', 'JSON', 'JsonParser', 'JsonReader', 'JSONObject', 2),
(64, 'What is the purpose of the strictfp keyword in Java?', 'To ensure consistent floating-point calculations', 'To create constants', 'To create static methods', 'To create abstract methods', 'To ensure consistent floating-point calculations', 2),
(65, 'Which method is used to sort arrays in Java?', 'Arrays.sort()', 'sort()', 'Array.sort()', 'Collections.sort()', 'Arrays.sort()', 2),
(66, 'What is the purpose of the native keyword in Java?', 'To indicate method implemented in native code', 'To create constants', 'To create static methods', 'To create abstract methods', 'To indicate method implemented in native code', 2),
(67, 'Which class is used to work with HTTP requests in Java?', 'HttpURLConnection', 'HttpClient', 'HttpRequest', 'HttpResponse', 'HttpURLConnection', 2),
(68, 'What is the purpose of the instanceof operator in Java?', 'To check object type', 'To compare objects', 'To create objects', 'To clone objects', 'To check object type', 2),
(69, 'Which method is used to create a new thread in Java?', 'new Thread()', 'Thread.create()', 'Thread.new()', 'createThread()', 'new Thread()', 2),
(70, 'What is the purpose of the default keyword in Java?', 'To provide default implementation in interfaces', 'To create default constructors', 'To create default methods', 'To create default classes', 'To provide default implementation in interfaces', 2),

-- Python Programming Questions (Exam ID: 3)
(71, 'Which keyword is used to define a function in Python?', 'def', 'function', 'func', 'define', 'def', 3),
(72, 'What is the output of print(2 ** 3) in Python?', '8', '6', '9', '12', '8', 3),
(73, 'Which method is used to add elements to a list in Python?', 'append()', 'add()', 'insert()', 'push()', 'append()', 3),
(74, 'What is the purpose of the __init__ method in Python?', 'Constructor', 'Destructor', 'Getter', 'Setter', 'Constructor', 3),
(75, 'Which keyword is used for inheritance in Python?', 'class Child(Parent):', 'class Child extends Parent:', 'class Child inherits Parent:', 'class Child -> Parent:', 'class Child(Parent):', 3),
(76, 'What is the output of len([1, 2, 3, 4]) in Python?', '4', '3', '5', 'Error', '4', 3),
(77, 'Which method is used to remove elements from a list in Python?', 'remove()', 'delete()', 'pop()', 'erase()', 'remove()', 3),
(78, 'What is the purpose of the self parameter in Python methods?', 'To refer to instance', 'To refer to class', 'To refer to method', 'To refer to module', 'To refer to instance', 3),
(79, 'Which keyword is used to handle exceptions in Python?', 'try-except', 'try-catch', 'try-handle', 'try-error', 'try-except', 3),
(80, 'What is the output of "hello"[1:3] in Python?', 'el', 'ell', 'hel', 'lo', 'el', 3),
(81, 'Which method is used to sort a list in Python?', 'sort()', 'sorted()', 'order()', 'arrange()', 'sort()', 3),
(82, 'What is the purpose of the __str__ method in Python?', 'String representation', 'String conversion', 'String formatting', 'String parsing', 'String representation', 3),
(83, 'Which keyword is used to define a class in Python?', 'class', 'def', 'object', 'type', 'class', 3),
(84, 'What is the output of range(3) in Python?', '0, 1, 2', '1, 2, 3', '0, 1, 2, 3', '1, 2', '0, 1, 2', 3),
(85, 'Which method is used to join strings in Python?', 'join()', 'concat()', 'merge()', 'combine()', 'join()', 3),
(86, 'What is the purpose of the __len__ method in Python?', 'Length of object', 'Length of string', 'Length of list', 'Length of tuple', 'Length of object', 3),
(87, 'Which keyword is used for loops in Python?', 'for', 'while', 'loop', 'iterate', 'for', 3),
(88, 'What is the output of {1, 2, 3} & {2, 3, 4} in Python?', '{2, 3}', '{1, 4}', '{1, 2, 3, 4}', 'set()', '{2, 3}', 3),
(89, 'Which method is used to read files in Python?', 'open()', 'read()', 'file()', 'load()', 'open()', 3),
(90, 'What is the purpose of the __repr__ method in Python?', 'Developer representation', 'User representation', 'String representation', 'Object representation', 'Developer representation', 3),
(91, 'Which keyword is used to import modules in Python?', 'import', 'include', 'require', 'using', 'import', 3),
(92, 'What is the output of [x*2 for x in range(3)] in Python?', '[0, 2, 4]', '[1, 2, 3]', '[0, 1, 2]', '[2, 4, 6]', '[0, 2, 4]', 3),
(93, 'Which method is used to convert string to integer in Python?', 'int()', 'integer()', 'parse()', 'convert()', 'int()', 3),
(94, 'What is the purpose of the __add__ method in Python?', 'Addition operator', 'String concatenation', 'List concatenation', 'Number addition', 'Addition operator', 3),
(95, 'Which keyword is used to check conditions in Python?', 'if', 'when', 'case', 'check', 'if', 3),

-- Database Management Questions (Exam ID: 4)
(96, 'Which SQL command is used to retrieve data from a database?', 'SELECT', 'GET', 'FETCH', 'RETRIEVE', 'SELECT', 4),
(97, 'What is the purpose of PRIMARY KEY constraint in SQL?', 'Unique identifier', 'Foreign key reference', 'Check constraint', 'Default value', 'Unique identifier', 4),
(98, 'Which SQL command is used to insert new records?', 'INSERT INTO', 'ADD', 'CREATE', 'NEW', 'INSERT INTO', 4),
(99, 'What is the purpose of FOREIGN KEY constraint in SQL?', 'Referential integrity', 'Data validation', 'Type checking', 'Value constraint', 'Referential integrity', 4),
(100, 'Which SQL command is used to update existing records?', 'UPDATE', 'MODIFY', 'CHANGE', 'EDIT', 'UPDATE', 4),
(101, 'What is the purpose of NOT NULL constraint in SQL?', 'Mandatory field', 'Optional field', 'Default value', 'Check constraint', 'Mandatory field', 4),
(102, 'Which SQL command is used to delete records?', 'DELETE', 'REMOVE', 'DROP', 'ERASE', 'DELETE', 4),
(103, 'What is the purpose of UNIQUE constraint in SQL?', 'No duplicate values', 'Unique identifier', 'Foreign key', 'Primary key', 'No duplicate values', 4),
(104, 'Which SQL command is used to create tables?', 'CREATE TABLE', 'NEW TABLE', 'MAKE TABLE', 'BUILD TABLE', 'CREATE TABLE', 4),
(105, 'What is the purpose of CHECK constraint in SQL?', 'Data validation', 'Type checking', 'Value range', 'Format validation', 'Data validation', 4),
(106, 'Which SQL clause is used to filter results?', 'WHERE', 'FILTER', 'HAVING', 'CONDITION', 'WHERE', 4),
(107, 'What is the purpose of DEFAULT constraint in SQL?', 'Default value', 'Null value', 'Initial value', 'Starting value', 'Default value', 4),
(108, 'Which SQL clause is used to sort results?', 'ORDER BY', 'SORT BY', 'GROUP BY', 'ARRANGE BY', 'ORDER BY', 4),
(109, 'What is the purpose of INDEX in SQL?', 'Performance optimization', 'Data integrity', 'Security', 'Backup', 'Performance optimization', 4),
(110, 'Which SQL clause is used to group results?', 'GROUP BY', 'CLUSTER BY', 'COLLECT BY', 'SUMMARIZE BY', 'GROUP BY', 4),
(111, 'What is the purpose of JOIN in SQL?', 'Combine tables', 'Merge data', 'Link records', 'Connect databases', 'Combine tables', 4),
(112, 'Which SQL function is used to count records?', 'COUNT()', 'TOTAL()', 'SUM()', 'NUMBER()', 'COUNT()', 4),
(113, 'What is the purpose of VIEW in SQL?', 'Virtual table', 'Stored query', 'Data snapshot', 'Report', 'Virtual table', 4),
(114, 'Which SQL function is used to find maximum value?', 'MAX()', 'HIGHEST()', 'TOP()', 'PEAK()', 'MAX()', 4),
(115, 'What is the purpose of TRIGGER in SQL?', 'Automatic action', 'Data validation', 'Security check', 'Audit trail', 'Automatic action', 4),
(116, 'Which SQL function is used to find minimum value?', 'MIN()', 'LOWEST()', 'BOTTOM()', 'BASE()', 'MIN()', 4),
(117, 'What is the purpose of STORED PROCEDURE in SQL?', 'Reusable code', 'Data storage', 'Query optimization', 'Security', 'Reusable code', 4),
(118, 'Which SQL function is used to calculate average?', 'AVG()', 'AVERAGE()', 'MEAN()', 'MEDIAN()', 'AVG()', 4),
(119, 'What is the purpose of TRANSACTION in SQL?', 'Data consistency', 'Performance', 'Security', 'Backup', 'Data consistency', 4),
(120, 'Which SQL function is used to sum values?', 'SUM()', 'TOTAL()', 'ADD()', 'ACCUMULATE()', 'SUM()', 4),
(121, 'What is the purpose of NORMALIZATION in SQL?', 'Reduce redundancy', 'Improve performance', 'Increase security', 'Simplify queries', 'Reduce redundancy', 4),
(122, 'Which SQL operator is used for pattern matching?', 'LIKE', 'MATCH', 'PATTERN', 'SIMILAR', 'LIKE', 4),
(123, 'What is the purpose of DENORMALIZATION in SQL?', 'Improve performance', 'Reduce redundancy', 'Increase security', 'Simplify queries', 'Improve performance', 4),
(124, 'Which SQL clause is used to limit results?', 'LIMIT', 'TOP', 'FIRST', 'RESTRICT', 'LIMIT', 4),
(125, 'What is the purpose of AGGREGATE functions in SQL?', 'Calculate statistics', 'Format data', 'Validate input', 'Transform data', 'Calculate statistics', 4),
(126, 'Which SQL operator is used for null values?', 'IS NULL', '= NULL', 'NULL', 'EMPTY', 'IS NULL', 4),
(127, 'What is the purpose of SUBQUERY in SQL?', 'Nested query', 'Complex query', 'Multiple queries', 'Recursive query', 'Nested query', 4),
(128, 'Which SQL operator is used for range?', 'BETWEEN', 'RANGE', 'IN', 'WITHIN', 'BETWEEN', 4),
(129, 'What is the purpose of CURSOR in SQL?', 'Row-by-row processing', 'Batch processing', 'Bulk operations', 'Parallel processing', 'Row-by-row processing', 4),
(130, 'Which SQL operator is used for multiple values?', 'IN', 'MULTIPLE', 'LIST', 'ARRAY', 'IN', 4),

-- Web Technologies Questions (Exam ID: 5)
(131, 'Which HTML tag is used to create a hyperlink?', '<a>', '<link>', '<href>', '<url>', '<a>', 5),
(132, 'What is the purpose of CSS in web development?', 'Styling', 'Structure', 'Behavior', 'Database', 'Styling', 5),
(133, 'Which JavaScript keyword is used to declare variables?', 'var/let/const', 'dim', 'declare', 'variable', 'var/let/const', 5),
(134, 'What is the purpose of HTML5 semantic tags?', 'Meaningful structure', 'Styling', 'Animation', 'Database', 'Meaningful structure', 5),
(135, 'Which CSS property is used to change text color?', 'color', 'text-color', 'font-color', 'foreground', 'color', 5),
(136, 'What is the purpose of JavaScript in web development?', 'Interactivity', 'Structure', 'Styling', 'Database', 'Interactivity', 5),
(137, 'Which HTML tag is used to create images?', '<img>', '<image>', '<picture>', '<src>', '<img>', 5),
(138, 'What is the purpose of responsive web design?', 'Multiple devices', 'Fast loading', 'SEO optimization', 'Security', 'Multiple devices', 5),
(139, 'Which CSS property is used to change background color?', 'background-color', 'bg-color', 'background', 'color', 'background-color', 5),
(140, 'What is the purpose of DOM in JavaScript?', 'Document structure', 'Database connection', 'Server communication', 'File handling', 'Document structure', 5),
(141, 'Which HTML tag is used to create forms?', '<form>', '<input>', '<field>', '<submit>', '<form>', 5),
(142, 'What is the purpose of CSS Grid?', 'Layout system', 'Animation', 'Color scheme', 'Typography', 'Layout system', 5),
(143, 'Which JavaScript method is used to select elements?', 'querySelector()', 'getElement()', 'select()', 'find()', 'querySelector()', 5),
(144, 'What is the purpose of Flexbox in CSS?', 'Layout system', 'Animation', 'Color scheme', 'Typography', 'Layout system', 5),
(145, 'Which HTML5 API is used for local storage?', 'localStorage', 'webStorage', 'clientStorage', 'browserStorage', 'localStorage', 5),
(146, 'What is the purpose of AJAX in JavaScript?', 'Asynchronous requests', 'Animation', 'Validation', 'Styling', 'Asynchronous requests', 5),
(147, 'Which CSS property is used for margins?', 'margin', 'spacing', 'gap', 'padding', 'margin', 5),
(148, 'What is the purpose of JSON in web development?', 'Data format', 'Styling', 'Animation', 'Database', 'Data format', 5),
(149, 'Which JavaScript event is used for clicks?', 'onclick', 'click', 'press', 'tap', 'onclick', 5),
(150, 'What is the purpose of media queries in CSS?', 'Responsive design', 'Animation', 'Color scheme', 'Typography', 'Responsive design', 5),

-- Data Structures Questions (Exam ID: 6)
(151, 'Which data structure follows LIFO principle?', 'Stack', 'Queue', 'Array', 'Linked List', 'Stack', 6),
(152, 'What is the time complexity of binary search?', 'O(log n)', 'O(n)', 'O(n²)', 'O(1)', 'O(log n)', 6),
(153, 'Which data structure follows FIFO principle?', 'Queue', 'Stack', 'Array', 'Tree', 'Queue', 6),
(154, 'What is the purpose of hash table?', 'Fast lookup', 'Sorting', 'Searching', 'Storage', 'Fast lookup', 6),
(155, 'Which data structure is used for hierarchical data?', 'Tree', 'Graph', 'Stack', 'Queue', 'Tree', 6),
(156, 'What is the time complexity of array access?', 'O(1)', 'O(n)', 'O(log n)', 'O(n²)', 'O(1)', 6),
(157, 'Which data structure is used for network representation?', 'Graph', 'Tree', 'Stack', 'Queue', 'Graph', 6),
(158, 'What is the purpose of linked list?', 'Dynamic size', 'Fast access', 'Memory efficiency', 'Sorting', 'Dynamic size', 6),
(159, 'Which sorting algorithm has O(n log n) average complexity?', 'Merge Sort', 'Bubble Sort', 'Selection Sort', 'Insertion Sort', 'Merge Sort', 6),
(160, 'What is the purpose of heap data structure?', 'Priority queue', 'Sorting', 'Searching', 'Storage', 'Priority queue', 6),

-- Operating Systems Questions (Exam ID: 7)
(161, 'Which OS component manages processes?', 'Process Scheduler', 'Memory Manager', 'File System', 'I/O Manager', 'Process Scheduler', 7),
(162, 'What is the purpose of virtual memory?', 'Extend physical memory', 'Speed up processing', 'Improve security', 'Reduce storage', 'Extend physical memory', 7),
(163, 'Which scheduling algorithm gives priority to shorter processes?', 'SJF', 'FCFS', 'Round Robin', 'Priority', 'SJF', 7),
(164, 'What is the purpose of deadlock prevention?', 'Avoid resource conflicts', 'Speed up processing', 'Improve security', 'Reduce memory usage', 'Avoid resource conflicts', 7),
(165, 'Which OS component manages memory?', 'Memory Manager', 'Process Scheduler', 'File System', 'I/O Manager', 'Memory Manager', 7),
(166, 'What is the purpose of paging?', 'Memory management', 'Process scheduling', 'File handling', 'I/O operations', 'Memory management', 7),
(167, 'Which OS component manages files?', 'File System', 'Memory Manager', 'Process Scheduler', 'I/O Manager', 'File System', 7),
(168, 'What is the purpose of context switching?', 'Process switching', 'Memory allocation', 'File access', 'I/O handling', 'Process switching', 7),
(169, 'Which OS component manages I/O operations?', 'I/O Manager', 'Memory Manager', 'Process Scheduler', 'File System', 'I/O Manager', 7),
(170, 'What is the purpose of semaphore?', 'Process synchronization', 'Memory management', 'File handling', 'I/O operations', 'Process synchronization', 7),

-- Computer Networks Questions (Exam ID: 8)
(171, 'Which layer of OSI model handles routing?', 'Network Layer', 'Data Link Layer', 'Transport Layer', 'Application Layer', 'Network Layer', 8),
(172, 'What is the purpose of IP address?', 'Device identification', 'Security', 'Speed', 'Storage', 'Device identification', 8),
(173, 'Which protocol is used for web browsing?', 'HTTP', 'FTP', 'SMTP', 'POP3', 'HTTP', 8),
(174, 'What is the purpose of DNS?', 'Domain name resolution', 'Security', 'Speed', 'Storage', 'Domain name resolution', 8),
(175, 'Which layer of OSI model handles end-to-end communication?', 'Transport Layer', 'Network Layer', 'Data Link Layer', 'Application Layer', 'Transport Layer', 8),
(176, 'What is the purpose of MAC address?', 'Hardware identification', 'Network identification', 'Security', 'Speed', 'Hardware identification', 8),
(177, 'Which protocol is used for email?', 'SMTP', 'HTTP', 'FTP', 'Telnet', 'SMTP', 8),
(178, 'What is the purpose of router?', 'Network routing', 'Security', 'Speed', 'Storage', 'Network routing', 8),
(179, 'Which layer of OSI model handles data frames?', 'Data Link Layer', 'Network Layer', 'Transport Layer', 'Physical Layer', 'Data Link Layer', 8),
(180, 'What is the purpose of TCP?', 'Reliable communication', 'Speed', 'Security', 'Storage', 'Reliable communication', 8);

-- =====================================================
-- 5. USER_ACTIVITY TABLE
-- =====================================================
INSERT INTO user_activity (id, user_id, login_time, logout_time, logout_type) VALUES
(1, 6, '2024-03-20 09:30:00', '2024-03-20 10:30:00', 'LOGOUT'),
(2, 7, '2024-03-20 10:15:00', '2024-03-20 11:45:00', 'LOGOUT'),
(3, 8, '2024-03-20 11:00:00', '2024-03-20 12:30:00', 'TIMEOUT'),
(4, 9, '2024-03-20 13:45:00', '2024-03-20 15:15:00', 'LOGOUT'),
(5, 10, '2024-03-20 14:20:00', '2024-03-20 16:00:00', 'LOGOUT'),
(6, 11, '2024-03-21 09:00:00', '2024-03-21 10:45:00', 'LOGOUT'),
(7, 12, '2024-03-21 11:30:00', '2024-03-21 13:00:00', 'LOGOUT'),
(8, 13, '2024-03-21 14:15:00', NULL, 'ACTIVE'),
(9, 14, '2024-03-22 09:30:00', '2024-03-22 11:00:00', 'LOGOUT'),
(10, 15, '2024-03-22 10:00:00', '2024-03-22 12:30:00', 'LOGOUT');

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
(5, 28, 40, 28, 70.00, 'PASSED', '2024-03-21 13:00:00', '2024-03-21 11:30:00', 11, 2),
(6, 32, 40, 32, 80.00, 'PASSED', '2024-03-22 12:30:00', '2024-03-22 10:00:00', 14, 2),

-- Python Programming Results
(7, 20, 25, 20, 80.00, 'PASSED', '2024-03-20 15:00:00', '2024-03-20 14:20:00', 10, 3),
(8, 15, 25, 15, 60.00, 'PASSED', '2024-03-21 16:00:00', '2024-03-21 14:15:00', 13, 3),

-- Database Management Results
(9, 30, 35, 30, 85.71, 'PASSED', '2024-03-20 16:30:00', '2024-03-20 15:45:00', 11, 4),
(10, 25, 35, 25, 71.43, 'PASSED', '2024-03-21 17:00:00', '2024-03-21 16:00:00', 15, 4),

-- Web Technologies Results
(11, 18, 20, 18, 90.00, 'PASSED', '2024-03-21 09:30:00', '2024-03-21 08:30:00', 6, 5),
(12, 16, 20, 16, 80.00, 'PASSED', '2024-03-22 10:00:00', '2024-03-22 09:00:00', 8, 5);

-- =====================================================
-- VERIFICATION QUERIES
-- =====================================================

-- Verify data insertion
SELECT 'Users' as Table_Name, COUNT(*) as Record_Count FROM users
UNION ALL
SELECT 'Exams', COUNT(*) FROM exams
UNION ALL
SELECT 'Questions', COUNT(*) FROM questions
UNION ALL
SELECT 'User_Activity', COUNT(*) FROM user_activity
UNION ALL
SELECT 'Activities', COUNT(*) FROM activities
UNION ALL
SELECT 'Results', COUNT(*) FROM results
UNION ALL
SELECT 'Subjects', COUNT(*) FROM subject;

-- =====================================================
-- SAMPLE TEST QUERIES
-- =====================================================

-- Test user login data
SELECT u.id, u.name, u.email, u.role, e.exam_name, e.subject 
FROM users u 
LEFT JOIN exams e ON u.selected_exam_id = e.id 
WHERE u.role = 'STUDENT';

-- Test exam questions
SELECT e.exam_name, e.subject, COUNT(q.id) as question_count
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
GROUP BY e.id, e.exam_name, e.subject;

-- Test user results
SELECT u.name, u.email, e.exam_name, r.percentage, r.status, r.submitted_at
FROM results r
JOIN users u ON r.user_id = u.id
JOIN exams e ON r.exam_id = e.id
ORDER BY r.submitted_at DESC;

-- =====================================================
-- COMPLETION MESSAGE
-- =====================================================
SELECT 'Database restoration completed successfully!' as Status,
       NOW() as Completion_Time,
       'All tables populated with realistic sample data' as Message;
