package com.onlineexam.controller;

import com.onlineexam.model.Exam;
import com.onlineexam.model.Question;
import com.onlineexam.repository.ExamRepository;
import com.onlineexam.repository.QuestionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Controller
public class QuestionPdfController {

    @Autowired
    private ExamRepository examRepository;
    
    @Autowired
    private QuestionRepository questionRepository;

    @GetMapping("/admin/generate-pdf")
    public String showPdfPage() {
        return "admin_generate_pdf";
    }

    @PostMapping("/admin/generate-pdf")
    public String generatePdfQuestions(@RequestParam(value = "pdfType") String pdfType,
                                     RedirectAttributes redirectAttributes) {
        try {
            if ("subject".equals(pdfType)) {
                generatePdfBySubject();
                redirectAttributes.addFlashAttribute("message", "PDF files generated successfully by subject!");
            } else if ("exam".equals(pdfType)) {
                generatePdfByExam();
                redirectAttributes.addFlashAttribute("message", "PDF files generated successfully by exam!");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Error generating PDF: " + e.getMessage());
            e.printStackTrace();
        }
        
        return "redirect:/admin/generate-pdf";
    }

    private void generatePdfBySubject() throws Exception {
        // Get all exams
        List<Exam> exams = examRepository.findAll();
        
        // Group exams by subject
        Map<String, List<Exam>> examsBySubject = exams.stream()
                .collect(Collectors.groupingBy(exam -> exam.getSubject() != null ? exam.getSubject() : "Unknown"));
        
        // Create export directory
        String exportDir = "question_pdfs";
        File directory = new File(exportDir);
        if (!directory.exists()) {
            directory.mkdirs();
        }
        
        // Create PDF files for each subject
        for (Map.Entry<String, List<Exam>> entry : examsBySubject.entrySet()) {
            String subject = entry.getKey();
            List<Exam> subjectExams = entry.getValue();
            
            // Create PDF for this subject
            String fileName = exportDir + "/" + subject.replaceAll("[^a-zA-Z0-9]", "_") + "_Questions.pdf";
            File file = new File(fileName);
            
            Document document = new Document();
            PdfWriter.getInstance(document, new FileOutputStream(file));
            document.open();
            
            // Add title
            Font titleFont = new Font(Font.FontFamily.TIMES_ROMAN, 18, Font.BOLD);
            Paragraph title = new Paragraph(subject.toUpperCase() + " - IMPORT QUESTIONS", titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            document.add(title);
            document.add(Chunk.NEWLINE);
            
            // Add subject info
            Font infoFont = new Font(Font.FontFamily.TIMES_ROMAN, 12, Font.NORMAL);
            Paragraph info = new Paragraph("This PDF contains all questions for " + subject + " subject. You can use these questions for import into the system.", infoFont);
            document.add(info);
            document.add(Chunk.NEWLINE);
            document.add(Chunk.NEWLINE);
            
            int totalQuestions = 0;
            int examCounter = 1;
            
            // Process each exam for this subject
            for (Exam exam : subjectExams) {
                List<Question> questions = questionRepository.findByExamId(exam.getId());
                
                if (!questions.isEmpty()) {
                    // Add exam header
                    Font examFont = new Font(Font.FontFamily.TIMES_ROMAN, 14, Font.BOLD);
                    Paragraph examHeader = new Paragraph("EXAM " + examCounter + ": " + exam.getExamName(), examFont);
                    document.add(examHeader);
                    
                    // Add exam details
                    Font detailFont = new Font(Font.FontFamily.TIMES_ROMAN, 10, Font.ITALIC);
                    Paragraph examDetails = new Paragraph(
                        "Exam ID: " + exam.getId() + 
                        " | Questions: " + questions.size() + 
                        " | Duration: " + (exam.getDurationMinutes() != null ? exam.getDurationMinutes() + " minutes" : "Not specified"), 
                        detailFont
                    );
                    document.add(examDetails);
                    document.add(Chunk.NEWLINE);
                    
                    // Add questions
                    int questionNumber = 1;
                    for (Question question : questions) {
                        // Question number and text
                        Font questionFont = new Font(Font.FontFamily.TIMES_ROMAN, 11, Font.BOLD);
                        Paragraph questionText = new Paragraph("Q" + questionNumber + ": " + question.getQuestionText(), questionFont);
                        document.add(questionText);
                        
                        // Options
                        Font optionFont = new Font(Font.FontFamily.TIMES_ROMAN, 10, Font.NORMAL);
                        Paragraph optionA = new Paragraph("   A) " + question.getOptionA(), optionFont);
                        document.add(optionA);
                        
                        Paragraph optionB = new Paragraph("   B) " + question.getOptionB(), optionFont);
                        document.add(optionB);
                        
                        Paragraph optionC = new Paragraph("   C) " + question.getOptionC(), optionFont);
                        document.add(optionC);
                        
                        Paragraph optionD = new Paragraph("   D) " + question.getOptionD(), optionFont);
                        document.add(optionD);
                        
                        // Correct answer
                        Font answerFont = new Font(Font.FontFamily.TIMES_ROMAN, 10, Font.BOLD);
                        Paragraph correctAnswer = new Paragraph("   Correct Answer: " + question.getCorrectAnswer().toUpperCase(), answerFont);
                        document.add(correctAnswer);
                        
                        document.add(Chunk.NEWLINE);
                        questionNumber++;
                    }
                    
                    totalQuestions += questions.size();
                    document.add(Chunk.NEWLINE);
                    examCounter++;
                }
            }
            
            // Add summary
            Font summaryFont = new Font(Font.FontFamily.TIMES_ROMAN, 12, Font.BOLD);
            Paragraph summary = new Paragraph("SUBJECT SUMMARY", summaryFont);
            summary.setAlignment(Element.ALIGN_CENTER);
            document.add(summary);
            document.add(Chunk.NEWLINE);
            
            PdfPTable summaryTable = new PdfPTable(2);
            summaryTable.setWidthPercentage(100);
            
            PdfPCell cell1 = new PdfPCell(new Phrase("Total Exams"));
            PdfPCell cell2 = new PdfPCell(new Phrase(String.valueOf(subjectExams.size())));
            PdfPCell cell3 = new PdfPCell(new Phrase("Total Questions"));
            PdfPCell cell4 = new PdfPCell(new Phrase(String.valueOf(totalQuestions)));
            
            summaryTable.addCell(cell1);
            summaryTable.addCell(cell2);
            summaryTable.addCell(cell3);
            summaryTable.addCell(cell4);
            
            document.add(summaryTable);
            document.close();
            
            System.out.println("Created PDF: " + fileName + " with " + totalQuestions + " questions");
        }
    }

    private void generatePdfByExam() throws Exception {
        // Get all exams
        List<Exam> exams = examRepository.findAll();
        
        // Create export directory
        String exportDir = "question_pdfs_by_exam";
        File directory = new File(exportDir);
        if (!directory.exists()) {
            directory.mkdirs();
        }
        
        // Create separate PDF for each exam
        for (Exam exam : exams) {
            List<Question> questions = questionRepository.findByExamId(exam.getId());
            
            if (!questions.isEmpty()) {
                String fileName = exportDir + "/" + exam.getExamName().replaceAll("[^a-zA-Z0-9]", "_") + "_Questions.pdf";
                File file = new File(fileName);
                
                Document document = new Document();
                PdfWriter.getInstance(document, new FileOutputStream(file));
                document.open();
                
                // Add title
                Font titleFont = new Font(Font.FontFamily.TIMES_ROMAN, 18, Font.BOLD);
                Paragraph title = new Paragraph(exam.getExamName() + " - IMPORT QUESTIONS", titleFont);
                title.setAlignment(Element.ALIGN_CENTER);
                document.add(title);
                document.add(Chunk.NEWLINE);
                
                // Add exam info
                Font infoFont = new Font(Font.FontFamily.TIMES_ROMAN, 12, Font.NORMAL);
                Paragraph info = new Paragraph(
                    "Subject: " + (exam.getSubject() != null ? exam.getSubject() : "Unknown") + "\n" +
                    "Exam ID: " + exam.getId() + "\n" +
                    "Total Questions: " + questions.size() + "\n" +
                    "Duration: " + (exam.getDurationMinutes() != null ? exam.getDurationMinutes() + " minutes" : "Not specified") + "\n\n" +
                    "This PDF contains all questions for " + exam.getExamName() + ". You can use these questions for import into the system.", 
                    infoFont
                );
                document.add(info);
                document.add(Chunk.NEWLINE);
                
                // Add questions
                int questionNumber = 1;
                for (Question question : questions) {
                    // Question number and text
                    Font questionFont = new Font(Font.FontFamily.TIMES_ROMAN, 11, Font.BOLD);
                    Paragraph questionText = new Paragraph("Q" + questionNumber + ": " + question.getQuestionText(), questionFont);
                    document.add(questionText);
                    
                    // Options
                    Font optionFont = new Font(Font.FontFamily.TIMES_ROMAN, 10, Font.NORMAL);
                    Paragraph optionA = new Paragraph("   A) " + question.getOptionA(), optionFont);
                    document.add(optionA);
                    
                    Paragraph optionB = new Paragraph("   B) " + question.getOptionB(), optionFont);
                    document.add(optionB);
                    
                    Paragraph optionC = new Paragraph("   C) " + question.getOptionC(), optionFont);
                    document.add(optionC);
                    
                    Paragraph optionD = new Paragraph("   D) " + question.getOptionD(), optionFont);
                    document.add(optionD);
                    
                    // Correct answer
                    Font answerFont = new Font(Font.FontFamily.TIMES_ROMAN, 10, Font.BOLD);
                    Paragraph correctAnswer = new Paragraph("   Correct Answer: " + question.getCorrectAnswer().toUpperCase(), answerFont);
                    document.add(correctAnswer);
                    
                    document.add(Chunk.NEWLINE);
                    questionNumber++;
                }
                
                // Add summary
                Font summaryFont = new Font(Font.FontFamily.TIMES_ROMAN, 12, Font.BOLD);
                Paragraph summary = new Paragraph("EXAM SUMMARY", summaryFont);
                summary.setAlignment(Element.ALIGN_CENTER);
                document.add(summary);
                document.add(Chunk.NEWLINE);
                
                PdfPTable summaryTable = new PdfPTable(2);
                summaryTable.setWidthPercentage(100);
                
                PdfPCell cell1 = new PdfPCell(new Phrase("Subject"));
                PdfPCell cell2 = new PdfPCell(new Phrase(exam.getSubject() != null ? exam.getSubject() : "Unknown"));
                PdfPCell cell3 = new PdfPCell(new Phrase("Total Questions"));
                PdfPCell cell4 = new PdfPCell(new Phrase(String.valueOf(questions.size())));
                
                summaryTable.addCell(cell1);
                summaryTable.addCell(cell2);
                summaryTable.addCell(cell3);
                summaryTable.addCell(cell4);
                
                document.add(summaryTable);
                document.close();
                
                System.out.println("Created PDF: " + fileName + " with " + questions.size() + " questions");
            }
        }
    }
}
