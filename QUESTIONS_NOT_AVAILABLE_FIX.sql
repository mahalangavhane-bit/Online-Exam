-- =====================================================
-- QUESTIONS NOT AVAILABLE - IMMEDIATE FIX
-- =====================================================

-- Clear existing data and create fresh test data
DELETE FROM questions WHERE exam_id = 1;
DELETE FROM exams WHERE id = 1;

-- Create exam
INSERT INTO exams (id, exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES (1, 'BSC CS', 'BOOTSTRAP', 30, 30, 30, NOW());

-- Create questions with proper field names
INSERT INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(1, 'BOOTSTRAP', 'What is Bootstrap?', 'CSS Framework', 'JavaScript Library', 'Database System', 'Programming Language', 'CSS Framework'),

(1, 'BOOTSTRAP', 'Bootstrap is developed by?', 'Google', 'Facebook', 'Twitter', 'Microsoft', 'Twitter'),

(1, 'BOOTSTRAP', 'Bootstrap grid system has how many columns?', '12 columns', '10 columns', '16 columns', '8 columns', '12 columns'),

(1, 'BOOTSTRAP', 'Which class is used for responsive images?', '.img-fluid', '.img-responsive', '.responsive', '.img-auto', '.img-fluid'),

(1, 'BOOTSTRAP', 'What is Bootstrap container?', 'A container for content', 'A button style', 'A navigation menu', 'A table design', 'A container for content'),

(1, 'BOOTSTRAP', 'Which Bootstrap component is used for alerts?', '.alert', '.warning', '.message', '.notice', '.alert'),

(1, 'BOOTSTRAP', 'What is Bootstrap Jumbotron?', 'A large box for showcasing content', 'A navigation menu', 'A button style', 'A table design', 'A large box for showcasing content'),

(1, 'BOOTSTRAP', 'Which class is used for primary buttons?', '.btn-primary', '.btn-main', '.btn-blue', '.btn-important', '.btn-primary'),

(1, 'BOOTSTRAP', 'What is Bootstrap Carousel?', 'A slideshow component', 'A navigation menu', 'A form element', 'A table design', 'A slideshow component'),

(1, 'BOOTSTRAP', 'Which class is used for responsive tables?', '.table-responsive', '.table-mobile', '.responsive-table', '.mobile-table', '.table-responsive'),

(1, 'BOOTSTRAP', 'What is Bootstrap Modal?', 'A popup dialog', 'A navigation menu', 'A button style', 'A table design', 'A popup dialog'),

(1, 'BOOTSTRAP', 'Bootstrap uses which CSS preprocessor?', 'Sass', 'Less', 'Stylus', 'PostCSS', 'Sass'),

(1, 'BOOTSTRAP', 'Which Bootstrap version introduced flexbox utilities?', 'Bootstrap 4', 'Bootstrap 3', 'Bootstrap 5', 'Bootstrap 2', 'Bootstrap 4'),

(1, 'BOOTSTRAP', 'What is Bootstrap Navbar?', 'A navigation header', 'A button style', 'A form element', 'A table design', 'A navigation header'),

(1, 'BOOTSTRAP', 'Which class is used for centering text?', '.text-center', '.text-middle', '.text-align-center', '.center-text', '.text-center'),

(1, 'BOOTSTRAP', 'What is Bootstrap Grid System?', 'A responsive layout system', 'A button style', 'A navigation menu', 'A table design', 'A responsive layout system'),

(1, 'BOOTSTRAP', 'Which class is used for spacing?', '.m-3, .p-2', '.spacing', '.gap', '.margin-padding', '.m-3, .p-2'),

(1, 'BOOTSTRAP', 'What is Bootstrap Form?', 'A structured input interface', 'A button style', 'A navigation menu', 'A table design', 'A structured input interface'),

(1, 'BOOTSTRAP', 'Which class is used for cards?', '.card', '.box', '.panel', '.container', '.card'),

(1, 'BOOTSTRAP', 'What is Bootstrap Badge?', 'A small indicator or label', 'A button style', 'A navigation menu', 'A table design', 'A small indicator or label'),

(1, 'BOOTSTRAP', 'Which class is used for progress bars?', '.progress', '.bar', '.loading', '.status', '.progress'),

(1, 'BOOTSTRAP', 'What is Bootstrap Collapse?', 'A show/hide component', 'A button style', 'A navigation menu', 'A table design', 'A show/hide component'),

(1, 'BOOTSTRAP', 'Which class is used for dropdowns?', '.dropdown', '.menu', '.select', '.list', '.dropdown'),

(1, 'BOOTSTRAP', 'What is Bootstrap Tooltip?', 'A small popup with information', 'A button style', 'A navigation menu', 'A table design', 'A small popup with information'),

(1, 'BOOTSTRAP', 'Which class is used for pagination?', '.pagination', '.pages', '.navigation', '.page-links', '.pagination'),

(1, 'BOOTSTRAP', 'What is Bootstrap List Group?', 'A flexible component for displaying lists', 'A button style', 'A navigation menu', 'A table design', 'A flexible component for displaying lists'),

(1, 'BOOTSTRAP', 'Which class is used for breadcrumbs?', '.breadcrumb', '.navigation', '.path', '.trail', '.breadcrumb'),

(1, 'BOOTSTRAP', 'What is Bootstrap Media Object?', 'A component for aligning media with content', 'A button style', 'A navigation menu', 'A table design', 'A component for aligning media with content'),

(1, 'BOOTSTRAP', 'Which class is used for embedding videos?', '.embed-responsive', '.video', '.media', '.responsive-video', '.embed-responsive'),

(1, 'BOOTSTRAP', 'What is Bootstrap Scrollspy?', 'A navigation component that automatically updates', 'A button style', 'A navigation menu', 'A table design', 'A navigation component that automatically updates'),

(1, 'BOOTSTRAP', 'Which class is used for floating elements?', '.float-start, .float-end', '.left, .right', '.align-left, .align-right', '.position-left, .position-right', '.float-start, .float-end'),

(1, 'BOOTSTRAP', 'What is Bootstrap Offcanvas?', 'A sidebar component that slides in from the edge', 'A button style', 'A navigation menu', 'A table design', 'A sidebar component that slides in from the edge');

-- Update student to use exam ID 1
UPDATE users 
SET selected_exam_id = 1 
WHERE email = 'mahi@gmail.com' AND (selected_exam_id IS NULL OR selected_exam_id = 0);

-- Verification
SELECT '=== VERIFICATION ===' as info;

SELECT 
    e.id,
    e.exam_name,
    e.subject,
    e.duration_minutes,
    COUNT(q.id) as question_count
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
WHERE e.id = 1
GROUP BY e.id;

SELECT 
    u.name,
    u.email,
    u.selected_exam_id,
    (SELECT exam_name FROM exams WHERE id = u.selected_exam_id) as exam_name,
    (SELECT subject FROM exams WHERE id = u.selected_exam_id) as subject
FROM users u
WHERE u.email = 'mahi@gmail.com';

SELECT 
    COUNT(*) as total_questions
FROM questions 
WHERE exam_id = 1;
