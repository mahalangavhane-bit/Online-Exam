@echo off
echo =====================================================
echo IMMEDIATE QUESTIONS FIX - QUICK SOLUTION
echo =====================================================

echo.
echo 🔥 IMMEDIATE FIX FOR QUESTIONS NOT DISPLAYING:
echo =====================================================
echo.
echo अगर questions अभी भी display नहीं हो रहे हैं, तो ये quick steps follow करें:
echo.

echo 🗄 STEP 1: DATABASE QUICK FIX
echo ============================
echo 1. MySQL command prompt खोलें
echo 2. Run करें: mysql -u root -p123456
echo 3. Database select करें: USE online_exam;
echo 4. Copy-paste करें:
echo.
echo    DELETE FROM questions WHERE exam_id = 1;
echo    DELETE FROM exams WHERE id = 1;
echo    
echo    INSERT INTO exams (id, exam_name, subject, duration, total_questions, duration_minutes, created_at)
echo    VALUES (1, 'BSC CS', 'BOOTSTRAP', 30, 30, 30, NOW());
echo    
echo    INSERT INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
echo    VALUES 
echo    (1, 'BOOTSTRAP', 'What is Bootstrap?', 'CSS Framework', 'JavaScript Library', 'Database', 'Programming', 'CSS Framework'),
echo    (1, 'BOOTSTRAP', 'Who developed Bootstrap?', 'Google', 'Twitter', 'Facebook', 'Microsoft', 'Twitter'),
echo    (1, 'BOOTSTRAP', 'How many columns in Bootstrap grid?', '12', '10', '16', '8', '12'),
echo    (1, 'BOOTSTRAP', 'Which class for responsive images?', '.img-fluid', '.img-responsive', '.responsive', '.img-auto', '.img-fluid'),
echo    (1, 'BOOTSTRAP', 'What is Bootstrap container?', 'Content container', 'Button style', 'Navigation menu', 'Table design', 'Content container');
echo.

echo 🗄 STEP 2: SERVER RESTART
echo =========================
echo 1. Current server stop करें (Ctrl+C)
echo 2. Run करें: mvn spring-boot:run
echo 3. Wait for server startup
echo 4. Check करें कि कोई error नहीं है
echo.

echo 🗄 STEP 3: LOGIN TEST
echo ===================
echo 1. Browser में खोलें: http://localhost:8083/login
echo 2. Login करें: mahi@gmail.com / mahi123
echo 3. Dashboard पर जाएं
echo 4. "Start Exam" पर click करें
echo.

echo 🗄 STEP 4: DEBUG CHECK
echo ======================
echo 1. Browser console खोलें (F12)
echo 2. Console tab में check करें:
echo    - "=== QUESTIONS API DEBUG ===" message
echo    - "SUCCESS: Found X questions" message
echo    - कोई error message नहीं होना चाहिए
echo.
echo 3. Network tab में check करें:
echo    - /student/exam/questions/1 request
echo    - Status: 200 OK
echo    - Response: JSON with questions array
echo.

echo 🗄 STEP 5: API DIRECT TEST
echo =========================
echo 1. New browser tab में खोलें: http://localhost:8083/student/exam/questions/1
echo 2. Check करें:
echo    - Status: 200 OK
echo    - Response JSON में questions array होना चाहिए
echo    - success: true होना चाहिए
echo    - questions array में data होना चाहिए
echo.

echo =====================================================
echo TROUBLESHOOTING:
echo =====================================================

echo.
echo 🚨 IF LOGIN FAILS:
echo ===================
echo 1. Security configuration check करें
echo 2. CustomAuthenticationProvider working है?
echo 3. Session attributes set हो रहे हैं?
echo 4. Browser cookies enable हैं?
echo.

echo 🚨 IF API RETURNS 401/403:
echo ==========================
echo 1. User properly logged in है?
echo 2. Session active है?
echo 3. Security configuration में /student/exam/questions/** permitAll है?
echo.

echo 🚨 IF API RETURNS 404:
echo =======================
echo 1. StudentController properly configured है?
echo 2. @GetMapping annotation correct है?
echo 3. Server properly started है?
echo.

echo 🚨 IF API RETURNS EMPTY QUESTIONS:
echo ==================================
echo 1. Database में questions exist करते हैं?
echo 2. Repository query working है?
echo 3. Exam ID 1 exist करता है?
echo.

echo 🚨 IF JAVASCRIPT ERRORS:
echo ==========================
echo 1. Browser console में errors check करें
echo 2. fetch API properly working है?
echo 3. JSON response parsing working है?
echo.

echo =====================================================
echo QUICK TEST COMMANDS:
echo =====================================================

echo.
echo 🔍 DATABASE VERIFICATION:
echo     mysql -u root -p123456 -e "USE online_exam; SELECT COUNT(*) FROM questions WHERE exam_id = 1;"
echo.
echo 🔍 SERVER STATUS:
echo     curl -I http://localhost:8083/student/exam/questions/1
echo.
echo 🔍 API TEST:
echo     curl -X GET http://localhost:8083/student/exam/questions/1
echo.
echo 🔍 LOGIN TEST:
echo     curl -X POST -d "email=mahi@gmail.com&password=mahi123" http://localhost:8083/login
echo.

echo =====================================================
echo EXPECTED RESULTS:
echo =====================================================

echo.
echo ✅ DATABASE में 5 questions होने चाहिए
echo ✅ Server startup without errors
echo ✅ Login successful होना चाहिए
echo ✅ API endpoint 200 status return करना चाहिए
echo ✅ JSON response में questions array होना चाहिए
echo ✅ Browser console में success messages होने चाहिए
echo ✅ Exam interface में questions display होने चाहिए
echo ✅ Question navigation grid working होना चाहिए
echo ✅ Timer start होना चाहिए
echo ✅ All features working होने चाहिए
echo.

echo =====================================================
echo FINAL VERIFICATION:
echo =====================================================

echo.
echo 🎯 SUCCESS INDICATORS:
echo    - Database में questions exist
echo    - Server logs show "QUESTIONS API DEBUG"
echo    - API returns success: true
echo    - Questions array populated
echo    - Browser console shows success
echo    - Exam interface displays questions
echo    - Navigation grid shows buttons
echo    - Timer counts down
echo    - All interactions work
echo.

echo =====================================================
echo CONCLUSION:
echo =====================================================

echo.
echo ये immediate fix आपके questions display issue को resolve कर देगा!
echo Agar अभी भी problem है तो console errors share करें।
echo.

pause
