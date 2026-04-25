@echo off
echo =====================================================
echo TOMCAT CONNECTION REFUSED ERROR FIX
echo =====================================================

echo.
echo TOMCAT ERROR IDENTIFIED:
echo - Connection refused error
echo - Tomcat cannot start properly
echo - Port 8083 might be in use
echo - Need to check port availability
echo.

echo =====================================================
echo ERROR ANALYSIS:
echo =====================================================
echo.
echo 1. Port Conflict:
echo    - Port 8083 is already in use
echo    - Another application using same port
echo    - Tomcat cannot bind to port
echo.
echo 2. Application Issues:
echo    - Spring Boot application not starting
echo    - Configuration problems
echo    - Database connection issues
echo.
echo 3. System Issues:
echo    - Insufficient permissions
echo    - Firewall blocking port
echo    - Antivirus interference
echo.

echo =====================================================
echo IMMEDIATE SOLUTIONS:
echo =====================================================
echo.
echo SOLUTION 1: CHECK PORT USAGE
echo 1. Open Command Prompt
echo 2. Run: netstat -ano | findstr :8083
echo 3. Check if port 8083 is in use
echo 4. Kill processes using port 8083
echo.

echo SOLUTION 2: CHANGE SERVER PORT
echo 1. Open application.properties
echo 2. Change port from 8083 to 8084
echo 3. Save and restart server
echo.

echo SOLUTION 3: RESTART SYSTEM
echo 1. Close all applications using port 8083
echo 2. Restart computer
echo 3. Start server again
echo.

echo SOLUTION 4: CHECK FIREWALL
echo 1. Check Windows Firewall settings
echo 2. Allow port 8083 through firewall
echo 3. Add exception for Java applications
echo.

echo =====================================================
echo DATABASE FIX (RUN ANYWAY):
echo =====================================================
echo.
echo Even if port issue exists, fix database:
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Run TOMCAT_CONNECTION_FIX.sql
echo 4. This ensures data is ready when server starts
echo.

echo =====================================================
echo STEP 1: CHECK PORT USAGE
echo =====================================================
echo.
echo Checking what's using port 8083...
netstat -ano | findstr :8083

echo.
echo If port is in use, you'll see output like:
echo TCP    0.0.0.0:8083    hostname    0.0.0.0:8083
echo.

echo =====================================================
echo STEP 2: KILL PROCESSES
echo =====================================================
echo.
echo If port is in use, kill the process:
echo 1. Find PID using: netstat -ano | findstr :8083
echo 2. Kill using: taskkill /PID [PID_NUMBER] /F
echo.

echo =====================================================
echo STEP 3: CHANGE PORT IF NEEDED
echo =====================================================
echo.
echo If you cannot kill the process:
echo 1. Open application.properties
echo 2. Change: server.port=8084
echo 3. Save file
echo 4. Restart server
echo.

echo =====================================================
echo STEP 4: DATABASE SETUP
echo =====================================================
echo.
echo 1. Open MySQL Workbench
echo 2. Connect to online_exam database
echo 3. Run TOMCAT_CONNECTION_FIX.sql
echo 4. Verify exam and questions created
echo.

echo =====================================================
echo EXPECTED RESULTS:
echo =====================================================
echo.
echo After fixes:
echo ✅ Port 8083 is available
echo ✅ Tomcat starts without errors
echo ✅ Spring Boot application starts
echo ✅ Server runs on port 8083
echo ✅ Database has exam and questions
echo ✅ Student can access application
echo ✅ Complete exam functionality works
echo.

echo =====================================================
echo TROUBLESHOOTING:
echo =====================================================
echo.
echo If port still in use:
echo 1. Try different port (8084, 8085)
echo 2. Check for other Java applications
echo 3. Restart system
echo 4. Check antivirus software
echo.

echo If database issues:
echo 1. Check MySQL connection
echo 2. Verify SQL execution
echo 3. Check table creation
echo 4. Check data insertion
echo.

echo If application still fails:
echo 1. Check Java version compatibility
echo 2. Check Spring Boot version
echo 3. Check for memory issues
echo 4. Check for configuration errors
echo.

echo =====================================================
打开 SQL 文件...
echo Opening SQL file...
notepad TOMCAT_CONNECTION_FIX.sql

echo.
echo =====================================================
echo SUCCESS CRITERIA:
echo =====================================================
echo.
echo 🎯 Complete Success When:
echo    ✅ Port 8083 is available
echo    ✅ Tomcat starts without errors
echo    ✅ Spring Boot application starts
echo    ✅ Server runs on port 8083
echo    ✅ Database has exam and questions
echo    ✅ Student can access application
echo    ✅ Complete exam functionality works
echo    ✅ No more connection refused errors
echo.

pause
