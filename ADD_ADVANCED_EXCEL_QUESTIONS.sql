-- =====================================================
-- ADD 4 MODULE ADVANCED EXCEL QUESTIONS TO DATABASE
-- =====================================================

-- Create 4 Module Exam if not exists
INSERT IGNORE INTO exams (exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES ('4 Module Exam', 'Advanced Excel', 60, 30, 60, NOW());

-- Get the exam ID
SET @exam_id = (SELECT id FROM exams WHERE exam_name = '4 Module Exam' AND subject = 'Advanced Excel' LIMIT 1);

-- Insert Advanced Excel Questions - Module 1: Excel Fundamentals
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(@exam_id, 'Advanced Excel', 'What is the purpose of VLOOKUP function in Excel?', 'To look up values vertically in a table', 'To look up values horizontally in a table', 'To perform mathematical calculations', 'To create charts and graphs', 'A'),

(@exam_id, 'Advanced Excel', 'Which function is used to combine text from multiple cells?', 'CONCATENATE', 'COMBINE', 'JOIN', 'MERGE', 'A'),

(@exam_id, 'Advanced Excel', 'What is the difference between COUNT and COUNTA functions?', 'COUNT counts only numbers, COUNTA counts all cells', 'COUNTA counts only numbers, COUNT counts all cells', 'Both count the same type of data', 'COUNT is for text, COUNTA is for numbers', 'A'),

(@exam_id, 'Advanced Excel', 'Which function returns the current date and time?', 'NOW()', 'TODAY()', 'CURRENT()', 'DATETIME()', 'A'),

(@exam_id, 'Advanced Excel', 'What is the purpose of the IF function in Excel?', 'To perform logical tests and return different values', 'To calculate mathematical operations', 'To format cells based on conditions', 'To create charts', 'A');

-- Insert Advanced Excel Questions - Module 2: Data Analysis and Pivot Tables
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(@exam_id, 'Advanced Excel', 'What is a Pivot Table used for?', 'To summarize and analyze large datasets', 'To create visual charts only', 'To perform basic calculations', 'To format data', 'A'),

(@exam_id, 'Advanced Excel', 'Which of the following is NOT a Pivot Table field?', 'Values', 'Rows', 'Columns', 'Formulas', 'D'),

(@exam_id, 'Advanced Excel', 'How do you create a Pivot Table in Excel?', 'Insert > PivotTable', 'Data > PivotTable', 'Formulas > PivotTable', 'View > PivotTable', 'A'),

(@exam_id, 'Advanced Excel', 'What is a Slicer in Excel?', 'A visual filter for Pivot Tables and charts', 'A tool for cutting data', 'A formatting tool', 'A calculation function', 'A'),

(@exam_id, 'Advanced Excel', 'Which function is used to find the rank of a value in a dataset?', 'RANK.EQ', 'RANK', 'POSITION', 'ORDER', 'A');

-- Insert Advanced Excel Questions - Module 3: Advanced Charting and Visualization
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(@exam_id, 'Advanced Excel', 'Which chart type is best for showing trends over time?', 'Line chart', 'Pie chart', 'Bar chart', 'Scatter plot', 'A'),

(@exam_id, 'Advanced Excel', 'What is a Sparkline in Excel?', 'A small chart in a single cell', 'A large chart for presentations', 'A type of Pivot Table', 'A data validation tool', 'A'),

(@exam_id, 'Advanced Excel', 'Which chart type is best for showing parts of a whole?', 'Pie chart', 'Line chart', 'Scatter plot', 'Area chart', 'A'),

(@exam_id, 'Advanced Excel', 'How do you add a trendline to a chart?', 'Right-click on data series > Add Trendline', 'Insert > Trendline', 'Format > Trendline', 'Data > Trendline', 'A'),

(@exam_id, 'Advanced Excel', 'What is the purpose of a Combination Chart?', 'To display different chart types together', 'To combine multiple datasets', 'To create 3D visualizations', 'To add animations', 'A');

-- Insert Advanced Excel Questions - Module 4: Macros and Automation
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(@exam_id, 'Advanced Excel', 'What is a Macro in Excel?', 'A recorded sequence of actions', 'A mathematical formula', 'A chart type', 'A data validation rule', 'A'),

(@exam_id, 'Advanced Excel', 'Which programming language is used for Excel Macros?', 'VBA (Visual Basic for Applications)', 'Python', 'JavaScript', 'SQL', 'A'),

(@exam_id, 'Advanced Excel', 'How do you record a Macro in Excel?', 'View > Macros > Record Macro', 'Insert > Macro > Record', 'Data > Macro > Record', 'Developer > Record Macro', 'A'),

(@exam_id, 'Advanced Excel', 'What is the purpose of the Personal Macro Workbook?', 'To store macros that are available in all workbooks', 'To store macros for a single workbook', 'To store chart templates', 'To store data validation rules', 'A'),

(@exam_id, 'Advanced Excel', 'Which keyboard shortcut is used to run a macro?', 'Alt + F8', 'Ctrl + F8', 'Shift + F8', 'F8', 'A');

-- Insert Additional Advanced Excel Questions
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(@exam_id, 'Advanced Excel', 'What is the purpose of Data Validation in Excel?', 'To restrict the type of data entered in cells', 'To validate formulas', 'To check chart accuracy', 'To format cells', 'A'),

(@exam_id, 'Advanced Excel', 'Which function is used to look up values horizontally?', 'HLOOKUP', 'VLOOKUP', 'XLOOKUP', 'SEARCH', 'A'),

(@exam_id, 'Advanced Excel', 'What is a Conditional Format in Excel?', 'Formatting applied based on cell values', 'Standard formatting for all cells', 'Chart formatting', 'Pivot Table formatting', 'A'),

(@exam_id, 'Advanced Excel', 'Which function joins multiple text strings into one?', 'CONCAT', 'JOIN', 'MERGE', 'COMBINE', 'A'),

(@exam_id, 'Advanced Excel', 'What is the purpose of the SUBTOTAL function?', 'To calculate subtotals in filtered lists', 'To sum all values in a range', 'To count cells', 'To find averages', 'A'),

(@exam_id, 'Advanced Excel', 'Which function returns the day of the week for a date?', 'WEEKDAY', 'DAY', 'DATE', 'TIME', 'A'),

(@exam_id, 'Advanced Excel', 'What is a Data Table in Excel?', 'A tool for what-if analysis', 'A regular data table', 'A Pivot Table', 'A chart type', 'A'),

(@exam_id, 'Advanced Excel', 'Which function is used to round numbers to a specified number of digits?', 'ROUND', 'FLOOR', 'CEILING', 'TRUNC', 'A'),

(@exam_id, 'Advanced Excel', 'What is the purpose of Goal Seek in Excel?', 'To find the input value needed to achieve a specific result', 'To set goals for data entry', 'To create charts', 'To format data', 'A'),

(@exam_id, 'Advanced Excel', 'Which function is used to calculate loan payments?', 'PMT', 'LOAN', 'PAYMENT', 'CALCULATE', 'A');

-- Update student to have 4 Module Exam selected (if needed)
UPDATE users 
SET selected_exam_id = @exam_id 
WHERE email = 'mahi@gmail.com' AND selected_exam_id IS NULL;

-- Verify the setup
SELECT 
    e.id,
    e.exam_name,
    e.subject,
    e.duration_minutes,
    COUNT(q.id) as question_count
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
WHERE e.exam_name = '4 Module Exam' AND e.subject = 'Advanced Excel'
GROUP BY e.id;

-- Show sample questions
SELECT 
    q.id,
    q.question_text,
    q.option_a,
    q.option_b,
    q.option_c,
    q.option_d,
    q.correct_answer
FROM questions q
JOIN exams e ON q.exam_id = e.id
WHERE e.exam_name = '4 Module Exam' AND e.subject = 'Advanced Excel'
LIMIT 5;
