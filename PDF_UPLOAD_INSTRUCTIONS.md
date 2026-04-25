# PDF Upload Instructions for Questions

## Format Required for PDF Questions

The PDF parser expects questions in a specific format. Each question should be separated by a blank line.

### Format for Each Question:

```
Question Text Here

A) Option A text
B) Option B text
C) Option C text
D) Option D text
Correct Answer (A, B, C, or D)
```

### Example:

```
What is Java?

A) A programming language
B) A coffee brand
C) An operating system
D) A database
A

What is JVM?

A) Java Virtual Machine
B) Java Very Much
C) Java Verified Mode
D) None of the above
A
```

## Important Notes:

1. **Blank Lines**: Each question block must be separated by at least one blank line
2. **Option Prefixes**: Options can start with:
   - `A)`, `B)`, `C)`, `D)`
   - `A.`, `B.`, `C.`, `D.`
   - `A:`, `B:`, `C:`, `D:`
3. **Correct Answer**: The 6th line (optional) should contain the correct answer (A, B, C, or D)
   - If not provided, it defaults to option A
4. **Minimum Lines**: Each question block needs at least 5 lines (question + 4 options)

## Steps to Create PDF:

1. Open the `sample_questions.txt` file
2. Copy the questions (they are already in correct format)
3. Paste into Microsoft Word or Google Docs
4. Save as PDF
5. Upload the PDF using the admin panel

## Alternative: Use Online Tools

1. Go to any online text-to-PDF converter
2. Copy questions from `sample_questions.txt`
3. Convert to PDF
4. Upload

## Testing:

After uploading, go to:
- Admin Dashboard → View Questions
- Select the exam you uploaded questions for
- You should see all uploaded questions in the list

## Sample Questions File:

A file named `sample_questions.txt` has been created with 30 sample questions in the correct format. You can use this to create your PDF.

