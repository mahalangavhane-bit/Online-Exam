@echo off
echo ========================================
echo    FINDING MYSQL INSTALLATION
echo ========================================
echo.

echo Checking common MySQL paths...

if exist "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" (
    echo ✅ Found MySQL at: C:\Program Files\MySQL\MySQL Server 8.0\bin\
    echo.
    echo Run this command:
    echo "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p online_exam < QUICK_TEST.sql
    goto :found
)

if exist "C:\Program Files\MySQL\MySQL Server 5.7\bin\mysql.exe" (
    echo ✅ Found MySQL at: C:\Program Files\MySQL\MySQL Server 5.7\bin\
    echo.
    echo Run this command:
    echo "C:\Program Files\MySQL\MySQL Server 5.7\bin\mysql.exe" -u root -p online_exam < QUICK_TEST.sql
    goto :found
)

if exist "C:\xampp\mysql\bin\mysql.exe" (
    echo ✅ Found MySQL at: C:\xampp\mysql\bin\
    echo.
    echo Run this command:
    echo "C:\xampp\mysql\bin\mysql.exe" -u root -p online_exam < QUICK_TEST.sql
    goto :found
)

if exist "C:\wamp64\bin\mysql\mysql8.0.31\bin\mysql.exe" (
    echo ✅ Found MySQL at: C:\wamp64\bin\mysql\mysql8.0.31\bin\
    echo.
    echo Run this command:
    echo "C:\wamp64\bin\mysql\mysql8.0.31\bin\mysql.exe" -u root -p online_exam < QUICK_TEST.sql
    goto :found
)

echo ❌ MySQL not found in common locations
echo.
echo Please install MySQL or check your MySQL installation
echo Common locations to check:
echo - C:\Program Files\MySQL\MySQL Server *\bin\
echo - C:\xampp\mysql\bin\
echo - C:\wamp64\bin\mysql\*\bin\
echo.
goto :end

:found
echo.
echo You can also add MySQL to PATH:
echo set PATH=%PATH%;[MySQL path found above]
echo.

:end
pause
