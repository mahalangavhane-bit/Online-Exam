@echo off
echo =====================================================
echo EXAM ID 18 ERROR - COMPLETE FIX
echo =====================================================

echo.
echo PROBLEM IDENTIFIED:
echo - Error on: http://localhost:8083/student/exam/start/18
echo - Exam ID 18 doesn't exist in database
echo - Need to create exam ID 18 with Advanced Excel questions
echo.

echo =====================================================
echo WHAT THE ERROR MEANS:
echo =====================================================
echo.
echo 1. Exam ID 18 not found in database
echo 2. No questions available for exam ID 18
echo 3. Student might have wrong exam selected
echo 4. URL mapping issue with missing exam
echo.

echo =====================================================
echo SOLUTION OVERVIEW:
echo =====================================================
echo.
echo 1. Create exam ID 18 (4 Module Exam - Advanced Excel)
echo 2. Add 30 Advanced Excel questions
echo 3. Update student to use exam ID 18
echo 4. Verify all data exists
echo 5. Test exam start functionality
echo.

echo =====================================================
echo EXAM ID 18 DETAILS:
echo =====================================================
echo.
echo Exam ID: 18
echo Exam Name: 4 Module Exam
echo Subject: Advanced Excel
echo Duration: 60 minutes
echo Total Questions: 30
echo Modules: 4 covered
echo.

echo =====================================================
echo QUESTION BREAKDOWN:
echo =====================================================
echo.
echo Module 1: Excel Fundamentals (5 questions)
echo - VLOOKUP, CONCATENATE, COUNT/COUNTA, NOW, IF
echo.
echo Module 2: Data Analysis (5 questions)
echo - Pivot Tables, Slicers, RANK.EQ
echo.
echo Module 3: Advanced Charting (5 questions)
echo - Charts, Sparklines, Trendlines
echo.
echo Module 4: Macros and Automation (5 questions)
echo - Macros, VBA, Personal Macro Workbook
echo.
echo Additional: 10 more questions
echo - Data Validation, HLOOKUP, Conditional Formatting
echo - CONCAT, SUBTOTAL, WEEKDAY, Data Tables
echo - ROUND, Goal Seek, PMT function
echo.

echo =====================================================
echo STEP 1: FIX DATABASE
echo =====================================================
echo.
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Run SQL from FIX_EXAM_ID_18_ERROR.sql
echo 4. Verify exam ID 18 exists with questions
echo.

echo =====================================================
echo STEP 2: UPDATE STUDENT
echo =====================================================
echo.
echo - Student will be updated to use exam ID 18
echo - mahi@gmail.com will have 4 Module Exam selected
echo - Start Exam button will link to exam ID 18
echo.

echo =====================================================
echo STEP 3: TEST EXAM START
echo =====================================================
echo.
echo 1. Login: mahi@gmail.com / mahi123
echo 2. Go to: http://localhost:8083/student/dashboard
echo 3. Click "Start Exam" button
echo 4. Should go to: /student/exam/start/18
echo 5. Should load start_exam.html with questions
echo.

echo =====================================================
echo EXPECTED RESULTS:
echo =====================================================
echo.
echo After Fix:
echo - Exam ID 18 exists in database
echo - 30 Advanced Excel questions available
echo - Student has exam ID 18 selected
echo - Start Exam page loads correctly
echo - No more error on /student/exam/start/18
echo.

echo =====================================================
echo VERIFICATION CHECKS:
echo =====================================================
echo.
echo 1. Check exam ID 18 exists:
echo    SELECT * FROM exams WHERE id = 18;
echo.
echo 2. Check questions for exam ID 18:
echo    SELECT COUNT(*) FROM questions WHERE exam_id = 18;
echo.
echo 3. Check student selection:
echo    SELECT selected_exam_id FROM users WHERE email = 'mahi@gmail.com';
echo.
echo 4. Test exam start URL:
echo    http://localhost:8083/student/exam/start/18
echo.

echo Opening SQL file...
notepad FIX_EXAM_ID_18_ERROR.sql

echo.
echo =====================================================
echo TROUBLESHOOTING:
echo =====================================================
echo.
echo If still error after fix:
echo 1. Check server console for stack trace
echo 2. Verify exam ID 18 exists
echo 3. Check questions for exam ID 18
echo 4. Verify student session
echo 5. Check URL mapping in controller
echo.

echo =====================================================
echo ALTERNATIVE APPROACHES:
echo =====================================================
echo.
echo If exam ID 18 fix doesn't work:
echo 1. Use existing exam ID (1, 17, etc.)
echo 2. Update student to use working exam ID
echo 3. Check StudentController for URL mapping
echo 4. Verify start_exam.html template works
echo.

echo =====================================================
echo SUCCESS CRITERIA:
echo =====================================================
echo.
echo ✅ Exam ID 18 created successfully
echo ✅ 30 questions added to database
echo ✅ Student updated to use exam ID 18
echo ✅ Start Exam page loads without error
echo ✅ Questions display correctly
echo ✅ Complete exam flow works
echo.

pause
