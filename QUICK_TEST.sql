-- Quick test data if nothing else works
DELETE FROM subject;
DELETE FROM exam;

INSERT INTO subject (coursename, subjectname, course_header, notes, assingment) VALUES
('BSC CS', 'HTML', 'Web Development', 'HTML5 basics', 'HTML assignments'),
('BSC CS', 'JavaScript', 'Web Development', 'JS basics', 'JS assignments'),
('BSC CS', 'React', 'Web Development', 'React basics', 'React assignments'),
('BSC CS', 'Python', 'Programming', 'Python basics', 'Python assignments'),
('BSC CS', 'SQL', 'Database', 'SQL basics', 'SQL assignments'),
('BSC IT', 'HTML', 'Web Development', 'HTML5 basics', 'HTML assignments'),
('BSC IT', 'JavaScript', 'Web Development', 'JS basics', 'JS assignments'),
('BSC IT', 'Python', 'Programming', 'Python basics', 'Python assignments'),
('GRAPHIC DESIGNING', 'Photoshop', 'Design Tools', 'PS basics', 'PS assignments'),
('GRAPHIC DESIGNING', 'Illustrator', 'Design Tools', 'AI basics', 'AI assignments'),
('Data Science (DS)', 'Python', 'Programming', 'Python for DS', 'Python DS assignments'),
('Data Science (DS)', 'Machine Learning', 'AI/ML', 'ML basics', 'ML assignments'),
('DIGITAL MARKETING', 'SEO', 'Marketing', 'SEO basics', 'SEO assignments'),
('DIGITAL MARKETING', 'Social Media', 'Marketing', 'SMM basics', 'SMM assignments'),
('CYBER SECURITY', 'Ethical Hacking', 'Security', 'Hacking basics', 'Hacking assignments');

INSERT INTO exam (exam_name, subject, duration, created_at) VALUES
('BSC CS', 'HTML', 60, NOW()),
('BSC CS', 'JavaScript', 60, NOW()),
('BSC CS', 'Python', 60, NOW()),
('BSC IT', 'HTML', 60, NOW()),
('GRAPHIC DESIGNING', 'Photoshop', 60, NOW()),
('Data Science (DS)', 'Python', 60, NOW()),
('DIGITAL MARKETING', 'SEO', 60, NOW()),
('CYBER SECURITY', 'Ethical Hacking', 60, NOW());

SELECT 'QUICK TEST DATA IMPORTED' as status;
SELECT COUNT(*) as total_subjects FROM subject;
SELECT COUNT(*) as total_exams FROM exam;
SELECT DISTINCT coursename FROM subject ORDER BY coursename;
SELECT subjectname FROM subject WHERE coursename = 'BSC CS' ORDER BY subjectname;
