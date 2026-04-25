-- =====================================================
-- MISSING SUBJECTS DATABASE IMPORT
-- =====================================================

-- Create exams for all missing subjects
INSERT IGNORE INTO exams (exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES 
('BSC CS', 'Data Structures and Algorithms', 60, 30, 60, NOW()),
('BSC CS', 'Operating Systems', 60, 30, 60, NOW()),
('BSC CS', 'Computer Networks', 60, 30, 60, NOW()),
('BSC CS', 'Database Management Systems', 60, 30, 60, NOW()),
('BSC CS', 'Software Engineering', 60, 30, 60, NOW()),
('BSC CS', 'Artificial Intelligence', 60, 30, 60, NOW()),
('BSC CS', 'Machine Learning', 60, 30, 60, NOW()),
('BSC CS', 'Web Development Advanced', 60, 30, 60, NOW()),
('BSC CS', 'Mobile Application Development', 60, 30, 60, NOW()),
('BSC CS', 'Cloud Computing', 60, 30, 60, NOW()),
('BSC CS', 'Cyber Security', 60, 30, 60, NOW()),
('BSC CS', 'Blockchain Technology', 60, 30, 60, NOW()),
('BSC CS', 'Internet of Things', 60, 30, 60, NOW()),
('BSC CS', 'Big Data Analytics', 60, 30, 60, NOW()),
('BSC CS', 'DevOps Engineering', 60, 30, 60, NOW());

-- Get exam IDs for each subject
SET @dsa_id = (SELECT id FROM exams WHERE subject = 'Data Structures and Algorithms');
SET @os_id = (SELECT id FROM exams WHERE subject = 'Operating Systems');
SET @cn_id = (SELECT id FROM exams WHERE subject = 'Computer Networks');
SET @dbms_id = (SELECT id FROM exams WHERE subject = 'Database Management Systems');
SET @se_id = (SELECT id FROM exams WHERE subject = 'Software Engineering');
SET @ai_id = (SELECT id FROM exams WHERE subject = 'Artificial Intelligence');
SET @ml_id = (SELECT id FROM exams WHERE subject = 'Machine Learning');
SET @web_id = (SELECT id FROM exams WHERE subject = 'Web Development Advanced');
SET @mobile_id = (SELECT id FROM exams WHERE subject = 'Mobile Application Development');
SET @cloud_id = (SELECT id FROM exams WHERE subject = 'Cloud Computing');
SET @cyber_id = (SELECT id FROM exams WHERE subject = 'Cyber Security');
SET @blockchain_id = (SELECT id FROM exams WHERE subject = 'Blockchain Technology');
SET @iot_id = (SELECT id FROM exams WHERE subject = 'Internet of Things');
SET @bigdata_id = (SELECT id FROM exams WHERE subject = 'Big Data Analytics');
SET @devops_id = (SELECT id FROM exams WHERE subject = 'DevOps Engineering');

-- Data Structures and Algorithms Questions
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(@dsa_id, 'Data Structures and Algorithms', 'What is the time complexity of binary search?', 'O(n)', 'O(log n)', 'O(n^2)', 'O(1)', 'B'),

(@dsa_id, 'Data Structures and Algorithms', 'Which data structure uses LIFO principle?', 'Queue', 'Stack', 'Array', 'Linked List', 'B'),

(@dsa_id, 'Data Structures and Algorithms', 'What is the height of a balanced binary tree with n nodes?', 'O(n)', 'O(log n)', 'O(n^2)', 'O(1)', 'B'),

(@dsa_id, 'Data Structures and Algorithms', 'Which sorting algorithm has the best average case time complexity?', 'Bubble Sort', 'Selection Sort', 'Quick Sort', 'Insertion Sort', 'C'),

(@dsa_id, 'Data Structures and Algorithms', 'What is a hash table?', 'A data structure that maps keys to values', 'A sorting algorithm', 'A tree structure', 'A graph structure', 'A'),

(@dsa_id, 'Data Structures and Algorithms', 'Which traversal method visits nodes in order: Left, Root, Right?', 'Preorder', 'Inorder', 'Postorder', 'Level Order', 'B'),

(@dsa_id, 'Data Structures and Algorithms', 'What is the space complexity of recursive quicksort?', 'O(1)', 'O(log n)', 'O(n)', 'O(n^2)', 'B'),

(@dsa_id, 'Data Structures and Algorithms', 'Which data structure is used for implementing BFS?', 'Stack', 'Queue', 'Priority Queue', 'Deque', 'B'),

(@dsa_id, 'Data Structures and Algorithms', 'What is a Red-Black Tree?', 'A self-balancing binary search tree', 'A graph coloring algorithm', 'A hash table variant', 'A heap structure', 'A'),

(@dsa_id, 'Data Structures and Algorithms', 'What is dynamic programming?', 'A method for solving complex problems by breaking them down', 'A programming language', 'A sorting algorithm', 'A data structure', 'A');

-- Operating Systems Questions
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(@os_id, 'Operating Systems', 'What is a process?', 'A program in execution', 'A compiled program', 'A source code file', 'A system call', 'A'),

(@os_id, 'Operating Systems', 'Which scheduling algorithm gives minimum average waiting time?', 'FCFS', 'SJF', 'Round Robin', 'Priority', 'B'),

(@os_id, 'Operating Systems', 'What is a semaphore?', 'A synchronization primitive', 'A scheduling algorithm', 'A memory management technique', 'A file system', 'A'),

(@os_id, 'Operating Systems', 'What is virtual memory?', 'A memory management technique', 'A physical memory type', 'A CPU register', 'A cache memory', 'A'),

(@os_id, 'Operating Systems', 'Which is not a state of a process?', 'New', 'Running', 'Waiting', 'Closed', 'D'),

(@os_id, 'Operating Systems', 'What is deadlock?', 'A situation where processes are waiting for each other', 'A system crash', 'A memory error', 'A file system error', 'A'),

(@os_id, 'Operating Systems', 'What is a page fault?', 'An interrupt when a page is not found in memory', 'A disk error', 'A network error', 'A CPU error', 'A'),

(@os_id, 'Operating Systems', 'Which is a real-time operating system?', 'Windows', 'Linux', 'QNX', 'DOS', 'C'),

(@os_id, 'Operating Systems', 'What is context switching?', 'Switching between processes', 'Switching between users', 'Switching between files', 'Switching between networks', 'A'),

(@os_id, 'Operating Systems', 'What is a file system?', 'A method for organizing and storing files', 'A programming language', 'A hardware component', 'A network protocol', 'A');

-- Computer Networks Questions
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(@cn_id, 'Computer Networks', 'Which layer of OSI model handles routing?', 'Network Layer', 'Data Link Layer', 'Transport Layer', 'Application Layer', 'A'),

(@cn_id, 'Computer Networks', 'What is the default port number for HTTP?', '80', '443', '8080', '3000', 'A'),

(@cn_id, 'Computer Networks', 'Which protocol is used for secure communication?', 'HTTPS', 'HTTP', 'FTP', 'Telnet', 'A'),

(@cn_id, 'Computer Networks', 'What is an IP address?', 'A unique identifier for a device on a network', 'A password for network access', 'A username for login', 'A file name', 'A'),

(@cn_id, 'Computer Networks', 'Which device operates at the Data Link Layer?', 'Switch', 'Router', 'Gateway', 'Firewall', 'A'),

(@cn_id, 'Computer Networks', 'What is DNS?', 'Domain Name System', 'Dynamic Network System', 'Data Network Service', 'Digital Network Security', 'A'),

(@cn_id, 'Computer Networks', 'Which protocol is connectionless?', 'UDP', 'TCP', 'FTP', 'HTTP', 'A'),

(@cn_id, 'Computer Networks', 'What is a MAC address?', 'A hardware address for network interface', 'A software address', 'An IP address', 'A port number', 'A'),

(@cn_id, 'Computer Networks', 'Which topology uses a central hub?', 'Star', 'Bus', 'Ring', 'Mesh', 'A'),

(@cn_id, 'Computer Networks', 'What is VPN?', 'Virtual Private Network', 'Virtual Public Network', 'Visual Private Network', 'Virtual Protocol Network', 'A');

-- Database Management Systems Questions
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(@dbms_id, 'Database Management Systems', 'What is a primary key?', 'A unique identifier for each record', 'A foreign key reference', 'An index field', 'A data type', 'A'),

(@dbms_id, 'Database Management Systems', 'Which SQL command is used to retrieve data?', 'SELECT', 'INSERT', 'UPDATE', 'DELETE', 'A'),

(@dbms_id, 'Database Management Systems', 'What is normalization?', 'Process of organizing data to reduce redundancy', 'Process of encrypting data', 'Process of backing up data', 'Process of compressing data', 'A'),

(@dbms_id, 'Database Management Systems', 'Which join returns all records from left table?', 'LEFT JOIN', 'RIGHT JOIN', 'INNER JOIN', 'FULL OUTER JOIN', 'A'),

(@dbms_id, 'Database Management Systems', 'What is a foreign key?', 'A key that refers to primary key of another table', 'A unique identifier', 'An index', 'A constraint', 'A'),

(@dbms_id, 'Database Management Systems', 'Which normal form eliminates partial dependencies?', '2NF', '1NF', '3NF', 'BCNF', 'A'),

(@dbms_id, 'Database Management Systems', 'What is a transaction?', 'A sequence of operations performed as a single unit', 'A single query', 'A database backup', 'A user session', 'A'),

(@dbms_id, 'Database Management Systems', 'Which SQL command modifies existing data?', 'UPDATE', 'INSERT', 'SELECT', 'DELETE', 'A'),

(@dbms_id, 'Database Management Systems', 'What is an index?', 'A data structure that improves query performance', 'A primary key', 'A foreign key', 'A constraint', 'A'),

(@dbms_id, 'Database Management Systems', 'What is ACID property?', 'Atomicity, Consistency, Isolation, Durability', 'Authentication, Authorization, Integrity, Durability', 'Atomicity, Consistency, Integrity, Durability', 'Authentication, Consistency, Isolation, Durability', 'A');

-- Software Engineering Questions
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(@se_id, 'Software Engineering', 'What is SDLC?', 'Software Development Life Cycle', 'System Development Life Cycle', 'Software Design Life Cycle', 'System Design Life Cycle', 'A'),

(@se_id, 'Software Engineering', 'Which model is iterative and incremental?', 'Agile', 'Waterfall', 'Spiral', 'V-Model', 'A'),

(@se_id, 'Software Engineering', 'What is a use case?', 'A description of how a user interacts with a system', 'A test case', 'A requirement', 'A design pattern', 'A'),

(@se_id, 'Software Engineering', 'Which is not a software quality attribute?', 'Cost', 'Reliability', 'Performance', 'Maintainability', 'A'),

(@se_id, 'Software Engineering', 'What is version control?', 'A system for managing changes to code', 'A testing tool', 'A deployment tool', 'A documentation system', 'A'),

(@se_id, 'Software Engineering', 'What is a design pattern?', 'A reusable solution to a commonly occurring problem', 'A coding standard', 'A testing methodology', 'A deployment strategy', 'A'),

(@se_id, 'Software Engineering', 'Which testing is done by developers?', 'Unit testing', 'Integration testing', 'System testing', 'User acceptance testing', 'A'),

(@se_id, 'Software Engineering', 'What is a requirement?', 'A condition or capability needed by a user', 'A design document', 'A test plan', 'A user manual', 'A'),

(@se_id, 'Software Engineering', 'What is refactoring?', 'Improving code structure without changing functionality', 'Adding new features', 'Fixing bugs', 'Writing documentation', 'A'),

(@se_id, 'Software Engineering', 'What is a prototype?', 'A preliminary version of a system', 'A final product', 'A test case', 'A user manual', 'A');

-- Verify all exams and questions created
SELECT '=== VERIFICATION ===' as info;
SELECT subject, COUNT(*) as question_count 
FROM questions 
GROUP BY subject 
ORDER BY subject;
