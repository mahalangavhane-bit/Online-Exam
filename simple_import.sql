-- Simple import for testing
INSERT IGNORE INTO subject (coursename, subjectname, course_header, notes, assingment) VALUES
('BSC CS', 'HTML', 'Web Development', 'HTML basics', 'HTML assignments'),
('BSC CS', 'JavaScript', 'Web Development', 'JavaScript basics', 'JS assignments'),
('BSC CS', 'React', 'Web Development', 'React basics', 'React assignments'),
('BSC CS', 'Python', 'Programming', 'Python basics', 'Python assignments'),
('BSC CS', 'SQL', 'Database', 'SQL basics', 'SQL assignments'),
('BSC IT', 'HTML', 'Web Development', 'HTML basics', 'HTML assignments'),
('BSC IT', 'JavaScript', 'Web Development', 'JavaScript basics', 'JS assignments'),
('BSC IT', 'Python', 'Programming', 'Python basics', 'Python assignments'),
('BCA', 'HTML', 'Web Development', 'HTML basics', 'HTML assignments'),
('BCA', 'JavaScript', 'Web Development', 'JavaScript basics', 'JS assignments'),
('GRAPHIC DESIGNING', 'Photoshop', 'Design Tools', 'Photoshop basics', 'PS assignments'),
('GRAPHIC DESIGNING', 'Illustrator', 'Design Tools', 'Illustrator basics', 'AI assignments'),
('Data Science (DS)', 'Python', 'Programming', 'Python for DS', 'Python assignments'),
('Data Science (DS)', 'Machine Learning', 'AI/ML', 'ML basics', 'ML assignments'),
('DIGITAL MARKETING', 'SEO', 'Marketing', 'SEO basics', 'SEO assignments');

-- Create sample exams
INSERT IGNORE INTO exam (exam_name, subject, duration, created_at) VALUES
('BSC CS', 'HTML', 60, NOW()),
('BSC CS', 'JavaScript', 60, NOW()),
('BSC CS', 'Python', 60, NOW()),
('BSC IT', 'HTML', 60, NOW()),
('GRAPHIC DESIGNING', 'Photoshop', 60, NOW()),
('Data Science (DS)', 'Python', 60, NOW()),
('DIGITAL MARKETING', 'SEO', 60, NOW());
