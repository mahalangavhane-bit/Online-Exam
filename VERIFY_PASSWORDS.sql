-- =====================================================
-- VERIFY ALL STUDENT PASSWORDS STATUS
-- =====================================================

-- CHECK ALL STUDENTS WITH PASSWORD TYPE
SELECT 
    email,
    password,
    name,
    role,
    CASE 
        WHEN password LIKE '$2a$%' THEN 'BCRYPT'
        ELSE 'PLAIN TEXT'
    END as password_type
FROM users 
WHERE role = 'student'
ORDER BY email;

-- COUNT STUDENTS BY PASSWORD TYPE
SELECT 
    COUNT(*) as total_students,
    SUM(CASE WHEN password LIKE '$2a$%' THEN 1 ELSE 0 END) as bcrypt_count,
    SUM(CASE WHEN password NOT LIKE '$2a$%' THEN 1 ELSE 0 END) as plain_text_count
FROM users 
WHERE role = 'student';

-- SPECIFICALLY CHECK MAHI
SELECT 
    email,
    password,
    name,
    role,
    CASE 
        WHEN password LIKE '$2a$%' THEN 'BCRYPT'
        ELSE 'PLAIN TEXT'
    END as password_type
FROM users 
WHERE email = 'mahi@gmail.com';

-- CHECK IF ANY BCRYPT PASSWORDS REMAIN
SELECT COUNT(*) as remaining_bcrypt_students 
FROM users 
WHERE role = 'student' AND password LIKE '$2a$%';

-- SHOW ALL PLAIN TEXT STUDENTS
SELECT 
    email as 'Student Email',
    password as 'Plain Password',
    name as 'Student Name'
FROM users 
WHERE role = 'student' AND password NOT LIKE '$2a$%'
ORDER BY email;
