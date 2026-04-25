# SQL SCRIPT RUN GUIDE - हिंदी में

## 🚀 SQL Script Run करने के तरीके

### 📋 Method 1: XAMPP MySQL Command Line (Recommended)

#### Step 1: XAMPP Start करें
1. XAMPP Control Panel open करें
2. Apache start करें
3. MySQL start करें
4. दोनों "Running" status में होने चाहिए

#### Step 2: Command Prompt Open करें
```
Win + R दबाएं
cmd टाइप करें
Enter दबाएं
```

#### Step 3: MySQL में जाएं
```cmd
cd C:\xampp\mysql\bin
mysql -u root -p
```
- Password छोड़ दें अगर set नहीं है
- या अपना password डालें

#### Step 4: Database Select करें
```sql
SHOW DATABASES;
USE online_exam;  -- अपना database name डालें
```

#### Step 5: SQL Script Run करें
```sql
SOURCE C:/Users/91965/OneDrive/Documents/NetBeansProjects/Online-Exam/DATABASE_RESTORATION_COMPLETE.sql;
```

---

### 🌐 Method 2: phpMyAdmin (Web Interface)

#### Step 1: phpMyAdmin Open करें
```
Browser में खोलें: http://localhost/phpmyadmin
```

#### Step 2: Database Select करें
1. Left panel से अपना database choose करें
2. अगर database नहीं है तो नया बनाएं

#### Step 3: Import Tab पर जाएं
1. Top menu में "Import" tab click करें
2. "Choose file" button click करें
3. SQL file select करें:
   ```
   DATABASE_RESTORATION_COMPLETE.sql
   ```
4. Scroll down करके "Go" button click करें

---

### 🔧 Method 3: MySQL Workbench

#### Step 1: MySQL Workbench Open करें
1. MySQL Workbench launch करें
2. अपना connection select करें

#### Step 2: SQL Editor Open करें
1. File → Open SQL Script
2. SQL file select करें
3. Execute button (lightning bolt) click करें

---

### 📱 Method 4: Command Line Direct

#### Step 1: Command Prompt Open करें
```cmd
cd C:\xampp\mysql\bin
```

#### Step 2: Direct Script Run करें
```cmd
mysql -u root -p database_name < "C:/Users/91965/OneDrive/Documents/NetBeansProjects/Online-Exam/DATABASE_RESTORATION_COMPLETE.sql"
```

---

## ✅ Verification Steps

### Step 1: Data Verify करें
```sql
-- Users count check करें
SELECT COUNT(*) as total_users FROM users;

-- Exams count check करें  
SELECT COUNT(*) as total_exams FROM exams;

-- Questions count check करें
SELECT COUNT(*) as total_questions FROM questions;
```

### Step 2: Sample Data Check करें
```sql
-- Users data देखें
SELECT id, name, email, role FROM users LIMIT 5;

-- Exams data देखें
SELECT id, exam_name, subject, duration_minutes FROM exams LIMIT 5;
```

---

## 🚨 Troubleshooting

### Problem 1: "Access denied"
**Solution:**
```cmd
mysql -u root -p
# अपना password डालें
```

### Problem 2: "Unknown database"
**Solution:**
```sql
CREATE DATABASE online_exam;
USE online_exam;
```

### Problem 3: File path error
**Solution:**
- Forward slashes use करें: `/`
- या double backslashes: `\\`

### Problem 4: Permission error
**Solution:**
- Command prompt "Run as administrator" में खोलें
- File को accessible location में move करें

---

## 🎯 Quick Test

### Login Credentials:
- **Admin:** admin@onlineexam.com / admin123
- **Faculty:** rajesh.kumar@college.edu / faculty123  
- **Student:** amit.patel@student.edu / student123

### Expected Results:
- 15 users
- 8 exams
- 180 questions
- 10 subjects
- 12 results

---

## 📞 Help Commands

### MySQL Commands:
```sql
SHOW DATABASES;           -- सभी databases देखें
SHOW TABLES;             -- सभी tables देखें
DESCRIBE users;          -- Table structure देखें
SELECT * FROM users;      -- Table data देखें
```

### XAMPP Commands:
```cmd
# XAMPP restart करने के लिए
# XAMPP Control Panel में:
# 1. MySQL stop करें
# 2. MySQL start करें
```

---

## 🎉 Success Message

जब script successfully run हो जाएगी, तो आपको message मिलेगा:
```
Database restoration completed successfully!
```

अब आप अपना Online Examination System use कर सकते हैं! 🚀
