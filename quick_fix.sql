-- Quick Fix for BSC CS and other courses
-- First, let's see what's in the subject table
SELECT 'Current courses in subject table:' as info;
SELECT DISTINCT coursename FROM subject;

-- Now add BSC CS with proper subjects
INSERT IGNORE INTO subject (coursename, subjectname, course_header, notes, assingment) VALUES
('BSC CS', 'HTML', 'Web Development', 'HTML5 and semantic markup', 'HTML5 assignments'),
('BSC CS', 'CSS', 'Web Development', 'CSS3 and responsive design', 'CSS3 assignments'),
('BSC CS', 'JavaScript', 'Web Development', 'JavaScript ES6+ programming', 'JavaScript assignments'),
('BSC CS', 'Bootstrap', 'Web Development', 'Bootstrap framework', 'Bootstrap assignments'),
('BSC CS', 'React', 'Web Development', 'React.js and hooks', 'React assignments'),
('BSC CS', 'Node.js', 'Web Development', 'Node.js backend development', 'Node.js assignments'),
('BSC CS', 'Python', 'Programming', 'Python programming fundamentals', 'Python assignments'),
('BSC CS', 'Java', 'Programming', 'Java programming', 'Java assignments'),
('BSC CS', 'C++', 'Programming', 'C++ programming', 'C++ assignments'),
('BSC CS', 'SQL', 'Database', 'SQL database queries', 'SQL assignments'),
('BSC CS', 'MySQL', 'Database', 'MySQL database management', 'MySQL assignments'),
('BSC CS', 'Data Structures', 'Computer Science', 'Data structures and algorithms', 'DSA assignments'),
('BSC CS', 'Operating Systems', 'Computer Science', 'OS concepts and processes', 'OS assignments'),
('BSC CS', 'Computer Networks', 'Computer Science', 'Network protocols and architecture', 'CN assignments'),
('BSC CS', 'Software Engineering', 'Computer Science', 'SDLC and software design', 'SE assignments');

-- Add more popular courses
INSERT IGNORE INTO subject (coursename, subjectname, course_header, notes, assingment) VALUES
('BSC IT', 'HTML', 'Web Development', 'HTML5 and semantic markup', 'HTML5 assignments'),
('BSC IT', 'JavaScript', 'Web Development', 'JavaScript ES6+ programming', 'JavaScript assignments'),
('BSC IT', 'Python', 'Programming', 'Python programming fundamentals', 'Python assignments'),
('BSC IT', 'SQL', 'Database', 'SQL database queries', 'SQL assignments'),
('BSC IT', 'Web Designing', 'Web Development', 'Modern web design principles', 'Web design assignments'),

('BCA', 'HTML', 'Web Development', 'HTML5 and semantic markup', 'HTML5 assignments'),
('BCA', 'JavaScript', 'Web Development', 'JavaScript ES6+ programming', 'JavaScript assignments'),
('BCA', 'Python', 'Programming', 'Python programming fundamentals', 'Python assignments'),
('BCA', 'Database Management', 'Database', 'Database concepts and management', 'DB assignments'),

('GRAPHIC DESIGNING', 'Photoshop', 'Design Tools', 'Adobe Photoshop', 'Photoshop assignments'),
('GRAPHIC DESIGNING', 'Illustrator', 'Design Tools', 'Adobe Illustrator', 'Illustrator assignments'),
('GRAPHIC DESIGNING', 'CorelDraw', 'Design Tools', 'CorelDRAW graphics', 'CorelDraw assignments'),
('GRAPHIC DESIGNING', 'InDesign', 'Design Tools', 'Adobe InDesign', 'InDesign assignments'),

('Data Science (DS)', 'Python', 'Programming', 'Python for data science', 'Python DS assignments'),
('Data Science (DS)', 'Machine Learning', 'AI/ML', 'Machine learning algorithms', 'ML assignments'),
('Data Science (DS)', 'Data Analytics', 'Data Science', 'Data analysis techniques', 'Analytics assignments'),
('Data Science (DS)', 'Statistics', 'Data Science', 'Statistical methods', 'Statistics assignments'),

('DIGITAL MARKETING', 'SEO', 'Marketing', 'Search Engine Optimization', 'SEO assignments'),
('DIGITAL MARKETING', 'Social Media Marketing', 'Marketing', 'Social media strategies', 'SMM assignments'),
('DIGITAL MARKETING', 'Content Marketing', 'Marketing', 'Content creation and strategy', 'Content assignments'),
('DIGITAL MARKETING', 'Google Analytics', 'Marketing', 'Web analytics and reporting', 'Analytics assignments'),

('CYBER SECURITY', 'Ethical Hacking', 'Security', 'Ethical hacking techniques', 'Hacking assignments'),
('CYBER SECURITY', 'Network Security', 'Security', 'Network security protocols', 'Network assignments'),
('CYBER SECURITY', 'Cryptography', 'Security', 'Encryption and decryption', 'Crypto assignments');

-- Verify the data was inserted
SELECT 'Verification - Total subjects added:' as info;
SELECT COUNT(*) as total_subjects FROM subject;

SELECT 'BSC CS subjects:' as info;
SELECT subjectname FROM subject WHERE coursename = 'BSC CS';

SELECT 'Available courses:' as info;
SELECT DISTINCT coursename FROM subject ORDER BY coursename;
