package com.onlineexam.controller;

import com.onlineexam.model.Exam;
import com.onlineexam.model.User;
import com.onlineexam.model.CourseSubjectMaster;
import com.onlineexam.repository.ExamRepository;
import com.onlineexam.repository.ResultRepository;
import com.onlineexam.repository.UserRepository;
import com.onlineexam.repository.CourseSubjectMasterRepository;
import com.onlineexam.config.SecurityConfig;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class UserController {

    @Autowired
    private UserRepository repo;

    @Autowired
    private ExamRepository examRepository;
    
    @Autowired
    private ResultRepository resultRepository;
    
    @Autowired
    private CourseSubjectMasterRepository courseSubjectMasterRepository;
    
    @Autowired
    private PasswordEncoder passwordEncoder;

    // Show Register Page
    @GetMapping("/register")
    public String showRegister(Model model) {
        // Check if examNames is already in model (from flash attributes)
        if (!model.containsAttribute("examNames")) {
            model.addAttribute("examNames", getMergedExamNames());
        }
        return "register";
    }

    // Helper to merge exam names from exams table and course-subject master
    private List<String> getMergedExamNames() {
        List<String> examListFromExams = examRepository.findDistinctExamNames();
        List<String> examListFromMaster = courseSubjectMasterRepository.findDistinctCourseNames();
        java.util.Set<String> merged = new java.util.TreeSet<>();
        if (examListFromExams != null) merged.addAll(examListFromExams);
        if (examListFromMaster != null) merged.addAll(examListFromMaster);
        return new java.util.ArrayList<>(merged);
    }

    // Handle Registration
    @PostMapping("/register")
    public String doRegister(
            @RequestParam String name,
            @RequestParam String email,
            @RequestParam String password,
            @RequestParam(value = "examName", required = false) String examName,
            @RequestParam(value = "subjectName", required = false) String subjectName,
            @RequestParam(value = "examDate", required = false) String examDate,
            @RequestParam(value = "examHour", required = false) String examHour,
            @RequestParam(value = "examMinute", required = false) String examMinute,
            @RequestParam(value = "examAMPM", required = false) String examAMPM,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (examName == null || examName.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Please select an exam!");
            redirectAttributes.addFlashAttribute("examNames", getMergedExamNames());
            return "redirect:/register";
        }
        
        if (subjectName == null || subjectName.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Please select a subject!");
            redirectAttributes.addFlashAttribute("examNames", getMergedExamNames());
            return "redirect:/register";
        }

        if (examDate == null || examDate.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Please select exam date!");
            redirectAttributes.addFlashAttribute("examNames", getMergedExamNames());
            return "redirect:/register";
        }

        if (examHour == null || examHour.isEmpty() || examMinute == null || examMinute.isEmpty() || examAMPM == null || examAMPM.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Please select exam time (Hour, Minute, and AM/PM)!");
            redirectAttributes.addFlashAttribute("examNames", getMergedExamNames());
            return "redirect:/register";
        }

        // Parse date
        LocalDate date = LocalDate.parse(examDate);
        
        // Convert 12-hour format to 24-hour format
        int hour = Integer.parseInt(examHour);
        int minute = Integer.parseInt(examMinute);
        
        if (examAMPM.equals("PM") && hour != 12) {
            hour += 12;
        } else if (examAMPM.equals("AM") && hour == 12) {
            hour = 0;
        }
        
        LocalTime time = LocalTime.of(hour, minute);
        LocalDateTime scheduledDateTime = LocalDateTime.of(date, time);

        // Check if scheduled date/time is in the past
        if (scheduledDateTime.isBefore(LocalDateTime.now())) {
            redirectAttributes.addFlashAttribute("errorMessage", "Exam date and time cannot be in the past! Please select a future date and time.");
            redirectAttributes.addFlashAttribute("examNames", courseSubjectMasterRepository.findDistinctCourseNames());
            return "redirect:/register";
        }

        // Find or create exam based on exam name and subject name
        Exam selectedExam = examRepository.findFirstByExamNameAndSubject(examName, subjectName)
                .orElseGet(() -> {
                    Exam newExam = new Exam();
                    newExam.setExamName(examName);
                    newExam.setSubject(subjectName);
                    return examRepository.save(newExam);
                });

        // Check if this exam has multiple subjects
        List<String> allSubjectsForExam = examRepository.findSubjectsByExamName(examName);
        if (allSubjectsForExam != null && allSubjectsForExam.size() > 1) {
            // Check how many subjects of this exam the user has already completed
            int completedSubjects = 0;
            for (String subject : allSubjectsForExam) {
                Exam examForSubject = examRepository.findFirstByExamNameAndSubject(examName, subject).orElse(null);
                if (examForSubject != null) {
                    User existingUser = repo.findByEmail(email);
                    if (existingUser != null && resultRepository.existsByUserAndExam(existingUser, examForSubject)) {
                        completedSubjects++;
                    }
                }
            }
            
            // Show warning if not all subjects are completed
            if (completedSubjects < allSubjectsForExam.size()) {
                redirectAttributes.addFlashAttribute("infoMessage", 
                    "This exam has " + allSubjectsForExam.size() + " subjects. You need to complete all subjects: " + 
                    String.join(", ", allSubjectsForExam) + ". You have completed " + completedSubjects + " subjects.");
            }
        }

        User existingUser = repo.findByEmail(email);
        if (existingUser != null) {
            // Block if the same exam was already completed
            boolean alreadyCompleted = resultRepository.existsByUserAndExam(existingUser, selectedExam);
            if (alreadyCompleted) {
                redirectAttributes.addFlashAttribute("errorMessage", "You have already completed this exam. Please choose another exam.");
                redirectAttributes.addFlashAttribute("examNames", getMergedExamNames());
                return "redirect:/register";
            }
            
            // Check if user is trying to register for same exam with same subject
            if (existingUser.getSelectedExam() != null && 
                existingUser.getSelectedExam().getExamName().equals(examName) && 
                existingUser.getSelectedExam().getSubject().equals(subjectName)) {
                redirectAttributes.addFlashAttribute("errorMessage", "You are already registered for this exam with the same subject. Please select a different subject for the same exam or choose a different exam.");
                redirectAttributes.addFlashAttribute("examNames", getMergedExamNames());
                return "redirect:/register";
            }
            
            // Allow updating exam (re-register) for same email with different subject
            try {
                existingUser.setName(name);
                existingUser.setPassword(password);
                existingUser.setSelectedExam(selectedExam);
                existingUser.setExamScheduledDateTime(scheduledDateTime);
                repo.save(existingUser);
                redirectAttributes.addFlashAttribute("successMessage", "Exam updated for your account. Please login to continue.");
                return "redirect:/login";
            } catch (Exception e) {
                redirectAttributes.addFlashAttribute("errorMessage", "Update failed: " + e.getMessage());
                redirectAttributes.addFlashAttribute("examNames", getMergedExamNames());
                return "redirect:/register";
            }
        }

        try {
            User user = new User();
            user.setName(name);
            user.setEmail(email);
            user.setPassword(password);
            user.setRole("student");
            user.setSelectedExam(selectedExam);
            user.setExamScheduledDateTime(scheduledDateTime);

            repo.save(user);
            redirectAttributes.addFlashAttribute("successMessage", "Registration Successful! Please login.");
            return "redirect:/login";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Registration failed: " + e.getMessage());
            redirectAttributes.addFlashAttribute("examNames", getMergedExamNames());
            return "redirect:/register";
        }
    }
    @GetMapping("/subject-by-exam")
    @ResponseBody
    public List<String> getSubjectsByExam(@RequestParam String examName){
        System.out.println("DEBUG: Looking for subjects for examName: '" + examName + "'");
        
        // Always use course_subject_master for subjects to get all available subjects
        // This ensures we get all subjects like MS EXCEL, MS WORD, etc. for "4 MODULE"
        List<String> subjectsFromMaster = courseSubjectMasterRepository.findSubjectsByCourseName(examName);
        System.out.println("DEBUG: Subjects from course_subject_master: " + subjectsFromMaster);
        
        System.out.println("DEBUG: Final returning: " + subjectsFromMaster);
        return subjectsFromMaster;
    }
    @GetMapping("/forgot-password")
    public String forgotPasswordPage(Model model){
        return "forgot_password";
    }
    
    @PostMapping("/forgot-password")
    public String handleForgotPassword(@RequestParam String email, Model model){
        try {
            if (email == null || email.trim().isEmpty()) {
                model.addAttribute("errorMessage", "Please enter your email address.");
                return "forgot_password";
            }
            
            User user = repo.findByEmail(email.trim());
            if (user != null) {
                // In a real application, you would send a password reset email here
                // For now, we'll just show a message
                model.addAttribute("message", "If this email exists, a password reset link will be sent to: " + email);
            } else {
                // For security, don't reveal if email exists or not
                model.addAttribute("message", "If this email exists, a password reset link will be sent.");
            }
        } catch (Exception e) {
            model.addAttribute("errorMessage", "An error occurred. Please try again later.");
        }
        return "forgot_password";
    }
    
}