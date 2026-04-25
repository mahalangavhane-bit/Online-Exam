-- =====================================================
-- FIX EXAM ID 18 ERROR - CREATE EXAM AND QUESTIONS
-- =====================================================

-- Check what exams exist
SELECT id, exam_name, subject FROM exams ORDER BY id;

-- Create exam ID 18 if not exists
INSERT IGNORE INTO exams (id, exam_name, subject, duration, total_questions, duration_minutes, created_at)
VALUES (18, '4 Module Exam', 'Advanced Excel', 60, 30, 60, NOW());

-- Create questions for exam ID 18
INSERT IGNORE INTO questions (exam_id, subject, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES 
(18, 'Advanced Excel', 'What is the purpose of VLOOKUP function in Excel?', 'To look up values vertically in a table', 'To look up values horizontally in a table', 'To perform mathematical calculations', 'To create charts and graphs', 'A'),

(18, 'Advanced Excel', 'Which function is used to combine text from multiple cells?', 'CONCATENATE', 'COMBINE', 'JOIN', 'MERGE', 'A'),

(18, 'Advanced Excel', 'What is the difference between COUNT and COUNTA functions?', 'COUNT counts only numbers, COUNTA counts all cells', 'COUNTA counts only numbers, COUNT counts all cells', 'Both count the same type of data', 'COUNT is for text, COUNTA is for numbers', 'A'),

(18, 'Advanced Excel', 'Which function returns the current date and time?', 'NOW()', 'TODAY()', 'CURRENT()', 'DATETIME()', 'A'),

(18, 'Advanced Excel', 'What is the purpose of the IF function in Excel?', 'To perform logical tests and return different values', 'To calculate mathematical operations', 'To format cells based on conditions', 'To create charts', 'A'),

(18, 'Advanced Excel', 'What is a Pivot Table used for?', 'To summarize and analyze large datasets', 'To create visual charts only', 'To perform basic calculations', 'To format data', 'A'),

(18, 'Advanced Excel', 'Which of the following is NOT a Pivot Table field?', 'Values', 'Rows', 'Columns', 'Formulas', 'D'),

(18, 'Advanced Excel', 'How do you create a Pivot Table in Excel?', 'Insert > PivotTable', 'Data > PivotTable', 'Formulas > PivotTable', 'View > PivotTable', 'A'),

(18, 'Advanced Excel', 'What is a Slicer in Excel?', 'A visual filter for Pivot Tables and charts', 'A tool for cutting data', 'A formatting tool', 'A calculation function', 'A'),

(18, 'Advanced Excel', 'Which function is used to find the rank of a value in a dataset?', 'RANK.EQ', 'RANK', 'POSITION', 'ORDER', 'A'),

(18, 'Advanced Excel', 'Which chart type is best for showing trends over time?', 'Line chart', 'Pie chart', 'Bar chart', 'Scatter plot', 'A'),

(18, 'Advanced Excel', 'What is a Sparkline in Excel?', 'A small chart in a single cell', 'A large chart for presentations', 'A type of Pivot Table', 'A data validation tool', 'A'),

(18, 'Advanced Excel', 'Which chart type is best for showing parts of a whole?', 'Pie chart', 'Line chart', 'Scatter plot', 'Area chart', 'A'),

(18, 'Advanced Excel', 'How do you add a trendline to a chart?', 'Right-click on data series > Add Trendline', 'Insert > Trendline', 'Format > Trendline', 'Data > Trendline', 'A'),

(18, 'Advanced Excel', 'What is the purpose of a Combination Chart?', 'To display different chart types together', 'To combine multiple datasets', 'To create 3D visualizations', 'To add animations', 'A'),

(18, 'Advanced Excel', 'What is a Macro in Excel?', 'A recorded sequence of actions', 'A mathematical formula', 'A chart type', 'A data validation rule', 'A'),

(18, 'Advanced Excel', 'Which programming language is used for Excel Macros?', 'VBA (Visual Basic for Applications)', 'Python', 'JavaScript', 'SQL', 'A'),

(18, 'Advanced Excel', 'How do you record a Macro in Excel?', 'View > Macros > Record Macro', 'Insert > Macro > Record', 'Data > Macro > Record', 'Developer > Record Macro', 'A'),

(18, 'Advanced Excel', 'What is the purpose of the Personal Macro Workbook?', 'To store macros that are available in all workbooks', 'To store macros for a single workbook', 'To store chart templates', 'To store data validation rules', 'A'),

(18, 'Advanced Excel', 'Which keyboard shortcut is used to run a macro?', 'Alt + F8', 'Ctrl + F8', 'Shift + F8', 'F8', 'A'),

(18, 'Advanced Excel', 'What is the purpose of Data Validation in Excel?', 'To restrict the type of data entered in cells', 'To validate formulas', 'To check chart accuracy', 'To format cells', 'A'),

(18, 'Advanced Excel', 'Which function is used to look up values horizontally?', 'HLOOKUP', 'VLOOKUP', 'XLOOKUP', 'SEARCH', 'A'),

(18, 'Advanced Excel', 'What is a Conditional Format in Excel?', 'Formatting applied based on cell values', 'Standard formatting for all cells', 'Chart formatting', 'Pivot Table formatting', 'A'),

(18, 'Advanced Excel', 'Which function joins multiple text strings into one?', 'CONCAT', 'JOIN', 'MERGE', 'COMBINE', 'A'),

(18, 'Advanced Excel', 'What is the purpose of the SUBTOTAL function?', 'To calculate subtotals in filtered lists', 'To sum all values in a range', 'To count cells', 'To find averages', 'A'),

(18, 'Advanced Excel', 'Which function returns the day of the week for a date?', 'WEEKDAY', 'DAY', 'DATE', 'TIME', 'A'),

(18, 'Advanced Excel', 'What is a Data Table in Excel?', 'A tool for what-if analysis', 'A regular data table', 'A Pivot Table', 'A chart type', 'A'),

(18, 'Advanced Excel', 'Which function is used to round numbers to a specified number of digits?', 'ROUND', 'FLOOR', 'CEILING', 'TRUNC', 'A'),

(18, 'Advanced Excel', 'What is the purpose of Goal Seek in Excel?', 'To find the input value needed to achieve a specific result', 'To set goals for data entry', 'To create charts', 'To format data', 'A'),

(18, 'Advanced Excel', 'Which function is used to calculate loan payments?', 'PMT', 'LOAN', 'PAYMENT', 'CALCULATE', 'A');

-- Update student to have exam ID 18 selected
UPDATE users 
SET selected_exam_id = 18 
WHERE email = 'mahi@gmail.com' AND (selected_exam_id IS NULL OR selected_exam_id = 0);

-- Verify exam ID 18 setup
SELECT 
    e.id,
    e.exam_name,
    e.subject,
    COUNT(q.id) as question_count
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
WHERE e.id = 18
GROUP BY e.id;

-- Check student setup
SELECT 
    u.name,
    u.email,
    u.selected_exam_id,
    e.exam_name,
    e.subject
FROM users u
LEFT JOIN exams e ON u.selected_exam_id = e.id
WHERE u.email = 'mahi@gmail.com';
