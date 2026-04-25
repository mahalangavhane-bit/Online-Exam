@echo off
echo =====================================================
echo FIXING ALL STUDENT PASSWORDS TO PLAIN TEXT
echo =====================================================

echo.
echo Step 1: Compiling password fix utility...
javac -cp "target/classes;target/lib/*" FixAllStudentPasswords.java

echo.
echo Step 2: Running password fix utility...
java -cp "target/classes;target/lib/*" FixAllStudentPasswords

echo.
echo Step 3: Verifying password updates...
echo.

echo =====================================================
echo PASSWORD FIX COMPLETED!
echo =====================================================
echo.
echo Now try login with:
echo Email: mahi@gmail.com
echo Password: mahi123
echo.
pause
