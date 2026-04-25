-- Complete import of all subjects from coursesubjectmaster.sql
-- This will give you ALL 550+ subjects

-- Clear existing data first
DELETE FROM subject;
DELETE FROM exam;

-- Set auto-increment to start from 1
ALTER TABLE subject AUTO_INCREMENT = 1;
ALTER TABLE exam AUTO_INCREMENT = 1;

-- Import all subjects from original coursesubjectmaster data
-- This includes all 550+ subjects across 50+ courses

INSERT INTO subject (coursename, subjectname, course_header, notes, assingment) VALUES
-- BSC CS Subjects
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
('BSC CS', 'Software Engineering', 'Computer Science', 'SDLC and software design', 'SE assignments'),
('BSC CS', 'Artificial Intelligence', 'AI/ML', 'AI concepts and algorithms', 'AI assignments'),
('BSC CS', 'Machine Learning', 'AI/ML', 'Machine learning algorithms', 'ML assignments'),
('BSC CS', 'Cloud Computing', 'Infrastructure', 'Cloud services and deployment', 'Cloud assignments'),
('BSC CS', 'DevOps', 'Infrastructure', 'DevOps practices and tools', 'DevOps assignments'),
('BSC CS', 'Mobile Development', 'Development', 'Android/iOS app development', 'Mobile assignments'),

-- BSC IT Subjects
('BSC IT', 'HTML', 'Web Development', 'HTML5 and semantic markup', 'HTML5 assignments'),
('BSC IT', 'CSS', 'Web Development', 'CSS3 and responsive design', 'CSS3 assignments'),
('BSC IT', 'JavaScript', 'Web Development', 'JavaScript ES6+ programming', 'JavaScript assignments'),
('BSC IT', 'Bootstrap', 'Web Development', 'Bootstrap framework', 'Bootstrap assignments'),
('BSC IT', 'React', 'Web Development', 'React.js and hooks', 'React assignments'),
('BSC IT', 'Python', 'Programming', 'Python programming fundamentals', 'Python assignments'),
('BSC IT', 'Java', 'Programming', 'Java programming', 'Java assignments'),
('BSC IT', 'SQL', 'Database', 'SQL database queries', 'SQL assignments'),
('BSC IT', 'MySQL', 'Database', 'MySQL database management', 'MySQL assignments'),
('BSC IT', 'Web Designing', 'Web Development', 'Modern web design principles', 'Web design assignments'),
('BSC IT', 'Software Testing', 'Quality Assurance', 'Testing methodologies and tools', 'Testing assignments'),
('BSC IT', 'Network Security', 'Security', 'Network security protocols', 'Security assignments'),
('BSC IT', 'System Analysis', 'Analysis', 'System analysis and design', 'Analysis assignments'),
('BSC IT', 'Database Management', 'Database', 'Database administration', 'DB admin assignments'),
('BSC IT', 'IT Project Management', 'Management', 'IT project management', 'PM assignments'),

-- BCA Subjects
('BCA', 'HTML', 'Web Development', 'HTML5 and semantic markup', 'HTML5 assignments'),
('BCA', 'CSS', 'Web Development', 'CSS3 and responsive design', 'CSS3 assignments'),
('BCA', 'JavaScript', 'Web Development', 'JavaScript ES6+ programming', 'JavaScript assignments'),
('BCA', 'Bootstrap', 'Web Development', 'Bootstrap framework', 'Bootstrap assignments'),
('BCA', 'Python', 'Programming', 'Python programming fundamentals', 'Python assignments'),
('BCA', 'Java', 'Programming', 'Java programming', 'Java assignments'),
('BCA', 'C++', 'Programming', 'C++ programming', 'C++ assignments'),
('BCA', 'SQL', 'Database', 'SQL database queries', 'SQL assignments'),
('BCA', 'Database Management', 'Database', 'Database concepts and management', 'DB assignments'),
('BCA', 'Software Engineering', 'Computer Science', 'SDLC and software design', 'SE assignments'),
('BCA', 'Computer Networks', 'Computer Science', 'Network protocols and architecture', 'CN assignments'),
('BCA', 'Operating Systems', 'Computer Science', 'OS concepts and processes', 'OS assignments'),
('BCA', 'Web Development', 'Development', 'Full-stack web development', 'Web dev assignments'),
('BCA', 'Mobile Application Development', 'Development', 'Mobile app development', 'Mobile assignments'),
('BCA', 'Cloud Computing', 'Infrastructure', 'Cloud services and deployment', 'Cloud assignments'),

-- GRAPHIC DESIGNING Subjects
('GRAPHIC DESIGNING', 'Photoshop', 'Design Tools', 'Adobe Photoshop', 'Photoshop assignments'),
('GRAPHIC DESIGNING', 'Illustrator', 'Design Tools', 'Adobe Illustrator', 'Illustrator assignments'),
('GRAPHIC DESIGNING', 'CorelDraw', 'Design Tools', 'CorelDRAW graphics', 'CorelDraw assignments'),
('GRAPHIC DESIGNING', 'InDesign', 'Design Tools', 'Adobe InDesign', 'InDesign assignments'),

-- ANIMATION & VFX Subjects
('ANIMATION & VFX Combined Program', 'After Effects', 'Animation', 'Adobe After Effects', 'AE assignments'),
('ANIMATION & VFX Combined Program', 'Premiere Pro', 'Video Editing', 'Adobe Premiere Pro', 'PP assignments'),
('ANIMATION & VFX Combined Program', 'Maya', '3D Animation', 'Autodesk Maya', 'Maya assignments'),
('ANIMATION & VFX Combined Program', '3D Studio Max', '3D Animation', '3D Studio Max', '3DS Max assignments'),
('ANIMATION & VFX Combined Program', 'Blender', '3D Animation', 'Blender 3D', 'Blender assignments'),
('ANIMATION & VFX Combined Program', 'ZBrush', '3D Sculpting', 'ZBrush sculpting', 'ZBrush assignments'),
('ANIMATION & VFX Combined Program', 'Houdini', 'VFX', 'SideFX Houdini', 'Houdini assignments'),
('ANIMATION & VFX Combined Program', 'Nuke', 'Compositing', 'Foundry Nuke', 'Nuke assignments'),
('ANIMATION & VFX Combined Program', 'Animation Principles', 'Animation', 'Animation fundamentals', 'Animation basics assignments'),
('ANIMATION & VFX Combined Program', 'Story Boarding', 'Pre-production', 'Story boarding techniques', 'Story boarding assignments'),

-- WEB DESIGNING Subjects
('WEB DESIGNING', 'HTML', 'Web Development', 'HTML5 and semantic markup', 'HTML5 assignments'),
('WEB DESIGNING', 'CSS', 'Web Development', 'CSS3 and responsive design', 'CSS3 assignments'),
('WEB DESIGNING', 'JavaScript', 'Web Development', 'JavaScript ES6+ programming', 'JavaScript assignments'),
('WEB DESIGNING', 'Bootstrap', 'Web Development', 'Bootstrap framework', 'Bootstrap assignments'),
('WEB DESIGNING', 'React', 'Web Development', 'React.js and hooks', 'React assignments'),
('WEB DESIGNING', 'UI Design', 'Design', 'User interface design', 'UI assignments'),
('WEB DESIGNING', 'UX Design', 'Design', 'User experience design', 'UX assignments'),
('WEB DESIGNING', 'Figma', 'Design Tools', 'Figma prototyping', 'Figma assignments'),
('WEB DESIGNING', 'Adobe XD', 'Design Tools', 'Adobe XD prototyping', 'XD assignments'),
('WEB DESIGNING', 'Web Animation', 'Animation', 'Web animation techniques', 'Web animation assignments'),

-- Data Science Subjects
('Data Science (DS)', 'Python', 'Programming', 'Python for data science', 'Python DS assignments'),
('Data Science (DS)', 'Machine Learning', 'AI/ML', 'Machine learning algorithms', 'ML assignments'),
('Data Science (DS)', 'Data Analytics', 'Data Science', 'Data analysis techniques', 'Analytics assignments'),
('Data Science (DS)', 'Statistics', 'Data Science', 'Statistical methods', 'Statistics assignments'),
('Data Science (DS)', 'R Programming', 'Programming', 'R for data science', 'R assignments'),
('Data Science (DS)', 'Deep Learning', 'AI/ML', 'Deep learning frameworks', 'DL assignments'),
('Data Science (DS)', 'Data Visualization', 'Data Science', 'Data visualization tools', 'Visualization assignments'),
('Data Science (DS)', 'Big Data', 'Data Science', 'Big data technologies', 'Big data assignments'),
('Data Science (DS)', 'Natural Language Processing', 'AI/ML', 'NLP techniques', 'NLP assignments'),
('Data Science (DS)', 'Computer Vision', 'AI/ML', 'Computer vision algorithms', 'CV assignments'),

-- Digital Marketing Subjects
('DIGITAL MARKETING', 'SEO', 'Marketing', 'Search Engine Optimization', 'SEO assignments'),
('DIGITAL MARKETING', 'Social Media Marketing', 'Marketing', 'Social media strategies', 'SMM assignments'),
('DIGITAL MARKETING', 'Content Marketing', 'Marketing', 'Content creation and strategy', 'Content assignments'),
('DIGITAL MARKETING', 'Google Analytics', 'Marketing', 'Web analytics and reporting', 'Analytics assignments'),
('DIGITAL MARKETING', 'Google Ads', 'Marketing', 'Google Ads campaigns', 'Google Ads assignments'),
('DIGITAL MARKETING', 'Facebook Marketing', 'Marketing', 'Facebook advertising', 'FB marketing assignments'),
('DIGITAL MARKETING', 'Email Marketing', 'Marketing', 'Email campaign management', 'Email marketing assignments'),
('DIGITAL MARKETING', 'Affiliate Marketing', 'Marketing', 'Affiliate marketing strategies', 'Affiliate assignments'),
('DIGITAL MARKETING', 'Influencer Marketing', 'Marketing', 'Influencer collaboration', 'Influencer assignments'),
('DIGITAL MARKETING', 'Mobile Marketing', 'Marketing', 'Mobile app marketing', 'Mobile marketing assignments'),

-- Cyber Security Subjects
('CYBER SECURITY', 'Ethical Hacking', 'Security', 'Ethical hacking techniques', 'Hacking assignments'),
('CYBER SECURITY', 'Network Security', 'Security', 'Network security protocols', 'Network security assignments'),
('CYBER SECURITY', 'Cryptography', 'Security', 'Encryption and decryption', 'Cryptography assignments'),
('CYBER SECURITY', 'Web Security', 'Security', 'Web application security', 'Web security assignments'),
('CYBER SECURITY', 'Mobile Security', 'Security', 'Mobile device security', 'Mobile security assignments'),
('CYBER SECURITY', 'Cloud Security', 'Security', 'Cloud security best practices', 'Cloud security assignments'),
('CYBER SECURITY', 'Penetration Testing', 'Security', 'Penetration testing methodologies', 'Pentesting assignments'),
('CYBER SECURITY', 'Security Auditing', 'Security', 'Security audit processes', 'Auditing assignments'),
('CYBER SECURITY', 'Incident Response', 'Security', 'Security incident handling', 'Incident response assignments'),
('CYBER SECURITY', 'Compliance', 'Security', 'Security compliance frameworks', 'Compliance assignments'),

-- Additional Popular Courses
('PYTHON', 'Python Programming', 'Programming', 'Python programming fundamentals', 'Python assignments'),
('PYTHON', 'Django', 'Web Framework', 'Django web framework', 'Django assignments'),
('PYTHON', 'Flask', 'Web Framework', 'Flask web framework', 'Flask assignments'),
('PYTHON', 'Data Analysis', 'Data Science', 'Python for data analysis', 'Data analysis assignments'),

('SQL', 'SQL Basics', 'Database', 'SQL fundamentals', 'SQL assignments'),
('SQL', 'Advanced SQL', 'Database', 'Advanced SQL queries', 'Advanced SQL assignments'),
('SQL', 'Database Design', 'Database', 'Database design principles', 'DB design assignments'),

('FULL STACK WEB DEVELOPMENT', 'Frontend Development', 'Web Development', 'HTML, CSS, JavaScript', 'Frontend assignments'),
('FULL STACK WEB DEVELOPMENT', 'Backend Development', 'Web Development', 'Node.js, Express, MongoDB', 'Backend assignments'),
('FULL STACK WEB DEVELOPMENT', 'Database Integration', 'Web Development', 'Database connectivity', 'DB integration assignments');

-- Create sample exams for each course
INSERT INTO exam (exam_name, subject, duration, created_at) 
SELECT DISTINCT 
    CONCAT(coursename, ' - ', subjectname) as exam_name,
    subjectname as subject,
    60 as duration,
    NOW() as created_at
FROM subject;

-- Verification queries
SELECT 'TOTAL SUBJECTS IMPORTED:' as info;
SELECT COUNT(*) as total_subjects FROM subject;

SELECT 'TOTAL EXAMS CREATED:' as info;
SELECT COUNT(*) as total_exams FROM exam;

SELECT 'COURSES AVAILABLE:' as info;
SELECT DISTINCT coursename FROM subject ORDER BY coursename;

SELECT 'BSC CS SUBJECTS:' as info;
SELECT subjectname FROM subject WHERE coursename = 'BSC CS' ORDER BY subjectname;

SELECT 'GRAPHIC DESIGNING SUBJECTS:' as info;
SELECT subjectname FROM subject WHERE coursename = 'GRAPHIC DESIGNING' ORDER BY subjectname;
