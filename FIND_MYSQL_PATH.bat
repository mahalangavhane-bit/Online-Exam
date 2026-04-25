@echo off
echo ========================================
echo FINDING MYSQL INSTALLATION PATH
echo ========================================
echo.

REM Check common MySQL installation paths
echo Checking common MySQL paths...

if exist "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" (
    echo Found MySQL at: C:\Program Files\MySQL\MySQL Server 8.0\bin
    echo.
    echo Run this command:
    echo "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p online_exam < Import_All_CourseSubjectMaster_Data.sql
    goto :end
)

if exist "C:\Program Files\MySQL\MySQL Server 5.7\bin\mysql.exe" (
    echo Found MySQL at: C:\Program Files\MySQL\MySQL Server 5.7\bin
    echo.
    echo Run this command:
    echo "C:\Program Files\MySQL\MySQL Server 5.7\bin\mysql.exe" -u root -p online_exam < Import_All_CourseSubjectMaster_Data.sql
    goto :end
)

if exist "C:\xampp\mysql\bin\mysql.exe" (
    echo Found MySQL at: C:\xampp\mysql\bin
    echo.
    echo Run this command:
    echo "C:\xampp\mysql\bin\mysql.exe" -u root -p online_exam < Import_All_CourseSubjectMaster_Data.sql
    goto :end
)

if exist "C:\wamp64\bin\mysql\mysql8.0.xx\bin\mysql.exe" (
    echo Found MySQL at: C:\wamp64\bin\mysql\mysql8.0.xx\bin
    echo.
    echo Run this command:
    echo "C:\wamp64\bin\mysql\mysql8.0.xx\bin\mysql.exe" -u root -p online_exam < Import_All_CourseSubjectMaster_Data.sql
    goto :end
)

echo MySQL not found in common locations!
echo.
echo Please check:
echo 1. MySQL is installed
echo 2. XAMPP/WAMP is installed
echo 3. MySQL Workbench is installed

:end
echo.
pause
