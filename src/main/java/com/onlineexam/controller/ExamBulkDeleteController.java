package com.onlineexam.controller;

import com.onlineexam.model.Exam;
import com.onlineexam.repository.ExamRepository;
import com.onlineexam.repository.QuestionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
public class ExamBulkDeleteController {

    @Autowired
    private ExamRepository examRepository;
    
    @Autowired
    private QuestionRepository questionRepository;

    @GetMapping("/admin/bulk-delete-exams")
    public String showBulkDeletePage(org.springframework.ui.Model model) {
        // Get all exams
        List<Exam> exams = examRepository.findAll();
        model.addAttribute("exams", exams);
        return "admin_bulk_delete_exams";
    }

    @PostMapping("/admin/bulk-delete-exams")
    public String bulkDeleteExams(RedirectAttributes redirectAttributes) {
        try {
            // Get all exams first
            List<Exam> allExams = examRepository.findAll();
            System.out.println("Total exams found: " + allExams.size());
            
            // Print all exam names for debugging
            for (Exam exam : allExams) {
                System.out.println("Exam: " + exam.getExamName() + " (ID: " + exam.getId() + ")");
            }
            
            int deletedCount = 0;
            int questionDeletedCount = 0;
            
            // List of exam names to delete (exact matching)
            String[] examsToDelete = {
                "BSC CS Bootstrap Assessment",
                "BSC CS Core Java Assessment",
                "BSC CS Python Programming Test",
                "BSC CS Database Management Exam",
                "BSC CS Web Technologies Quiz",
                "BSC CS Data Structures Test",
                "BSC CS Operating Systems Exam",
                "BSC CS Computer Networks Assessment",
                "BSC CS Artificial Intelligence Assessment",
                "BSC CS Bootstrap Assessment",
                "BSC CS Computer Networks Assessment",
                "BSC CS Core Java Assessment",
                "BSC CS Data Structures Assessment",
                "BSC CS Database Management Assessment",
                "BSC CS Operating Systems Assessment",
                "BSC CS Python Programming Assessment",
                "BSC CS Software Engineering Assessment",
                "BSC CS Web Technologies Assessment"
            };
            
            // Delete exams by exact match
            for (String examName : examsToDelete) {
                for (Exam exam : allExams) {
                    if (exam.getExamName() != null && exam.getExamName().contains(examName)) {
                        // Delete all questions for this exam
                        int questionCount = questionRepository.findByExamId(exam.getId()).size();
                        questionRepository.deleteByExamId(exam.getId());
                        questionDeletedCount += questionCount;
                        
                        // Delete the exam
                        examRepository.delete(exam);
                        deletedCount++;
                        
                        System.out.println("Deleted exam: " + exam.getExamName() + " (ID: " + exam.getId() + ") with " + questionCount + " questions");
                    }
                }
            }
            
            redirectAttributes.addFlashAttribute("message", 
                "Successfully deleted " + deletedCount + " exams and " + questionDeletedCount + " questions!");
            
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", 
                "Error deleting exams: " + e.getMessage());
            e.printStackTrace();
        }
        
        return "redirect:/admin/bulk-delete-exams";
    }

    @PostMapping("/admin/delete-all-exams")
    public String deleteAllExams(RedirectAttributes redirectAttributes) {
        try {
            // Count before deletion
            long examCount = examRepository.count();
            long questionCount = questionRepository.count();
            
            // Delete all questions first (to avoid foreign key constraint)
            questionRepository.deleteAll();
            
            // Delete all exams
            examRepository.deleteAll();
            
            redirectAttributes.addFlashAttribute("message", 
                "Successfully deleted all " + examCount + " exams and " + questionCount + " questions!");
            
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", 
                "Error deleting all exams: " + e.getMessage());
            e.printStackTrace();
        }
        
        return "redirect:/admin/bulk-delete-exams";
    }
}
