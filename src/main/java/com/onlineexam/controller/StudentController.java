//StudentController.java
package com.onlineexam.controller;

import com.onlineexam.model.Exam;
import com.onlineexam.model.Question;
import com.onlineexam.model.Result;
import com.onlineexam.model.User;
import com.onlineexam.repository.ExamRepository;
import com.onlineexam.repository.QuestionRepository;
import com.onlineexam.repository.ResultRepository;
import com.onlineexam.repository.UserRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.http.HttpSession;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/student")
public class StudentController {

    @Autowired
    private ExamRepository examRepository;

    @Autowired
    private QuestionRepository questionRepository;

    @Autowired
    private ResultRepository resultRepository;

    @Autowired
    private UserRepository userRepository;
    
    @PersistenceContext
    private EntityManager entityManager;

    // Helper method to format LocalDateTime to 12-hour format with AM/PM
    private String formatDateTimeWithAMPM(LocalDateTime dateTime) {
        if (dateTime == null) return "";
        int hour = dateTime.getHour();
        int minute = dateTime.getMinute();
        String ampm = hour < 12 ? "AM" : "PM";
        int hour12 = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
        return String.format("%02d-%02d-%04d %02d:%02d %s", 
            dateTime.getDayOfMonth(), dateTime.getMonthValue(), dateTime.getYear(),
            hour12, minute, ampm);
    }

    // Dashboard
    @GetMapping("/dashboard")
    public String studentDashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        
        // Refresh user from database to get selected exam
        user = userRepository.findById(user.getId()).orElseThrow();
        
        // Check if scheduled exam time has passed - if yes, cancel the exam
        if (user.getSelectedExam() != null && user.getExamScheduledDateTime() != null) {
            LocalDateTime now = LocalDateTime.now();
            // If scheduled time has passed (more than 2 hours), cancel the exam
            if (user.getExamScheduledDateTime().plusHours(2).isBefore(now)) {
                user.setSelectedExam(null);
                user.setExamScheduledDateTime(null);
                userRepository.save(user);
                model.addAttribute("errorMessage", "Your scheduled exam time has passed. Please register again to schedule a new exam.");
            }
        }
        
        // Add multiple subjects progress tracking
        if (user.getSelectedExam() != null) {
            String examName = user.getSelectedExam().getExamName();
            List<String> allSubjectsForExam = examRepository.findSubjectsByExamName(examName);
            
            if (allSubjectsForExam != null && allSubjectsForExam.size() > 1) {
                // Check completed subjects for this exam
                List<String> completedSubjects = new java.util.ArrayList<>();
                List<String> pendingSubjects = new java.util.ArrayList<>();
                
                for (String subject : allSubjectsForExam) {
                    Exam examForSubject = examRepository.findFirstByExamNameAndSubject(examName, subject).orElse(null);
                    if (examForSubject != null && resultRepository.existsByUserAndExam(user, examForSubject)) {
                        completedSubjects.add(subject);
                    } else {
                        pendingSubjects.add(subject);
                    }
                }
                
                model.addAttribute("allSubjectsForExam", allSubjectsForExam);
                model.addAttribute("completedSubjects", completedSubjects);
                model.addAttribute("pendingSubjects", pendingSubjects);
                model.addAttribute("totalSubjects", allSubjectsForExam.size());
                model.addAttribute("completedCount", completedSubjects.size());
                model.addAttribute("progressPercentage", (completedSubjects.size() * 100) / allSubjectsForExam.size());
            }
        }
        
        session.setAttribute("user", user);
        
        // Show only the selected exam
        if (user.getSelectedExam() != null) {
            Exam selectedExam = examRepository.findById(user.getSelectedExam().getId()).orElse(null);
            model.addAttribute("selectedExam", selectedExam);
            model.addAttribute("scheduledDateTime", user.getExamScheduledDateTime());
            if (user.getExamScheduledDateTime() != null) {
                model.addAttribute("scheduledDateTimeFormatted", formatDateTimeWithAMPM(user.getExamScheduledDateTime()));
            }
            
            // Check if this exam is already completed by the student
            if (selectedExam != null) {
                boolean examCompleted = resultRepository.existsByUserAndExam(user, selectedExam);
                model.addAttribute("examCompleted", examCompleted);
            }
        }
        
        model.addAttribute("user", user);
        return "StudentDashboard";
    }

    // Start Exam Page
    @GetMapping("/exam/start/{examId}")
    public String startExam(@PathVariable int examId, HttpSession session, Model model, RedirectAttributes redirectAttributes) {
        try {
            System.out.println("=== EXAM START DEBUG ===");
            System.out.println("Exam ID: " + examId);
            
            User user = (User) session.getAttribute("user");
            if (user == null) {
                System.out.println("ERROR: User session is null");
                return "redirect:/login";
            }
            
            System.out.println("Student: " + user.getName() + " (ID: " + user.getId() + ")");
            
            // Refresh user from database
            user = userRepository.findById(user.getId()).orElseThrow();

            Exam exam = examRepository.findById(examId).orElse(null);
            if (exam == null) {
                System.out.println("ERROR: Exam not found with ID: " + examId);
                redirectAttributes.addFlashAttribute("errorMessage", "Exam not found with ID: " + examId + "!");
                return "redirect:/student/dashboard";
            }
            
            System.out.println("Exam found: " + exam.getExamName() + " (ID: " + exam.getId() + ")");
            System.out.println("Subject: " + (exam.getSubject() != null ? exam.getSubject() : "NULL"));
            
            // Check if subject is null or empty
            if (exam.getSubject() == null || exam.getSubject().trim().isEmpty()) {
                System.out.println("ERROR: Exam subject is null or empty");
                redirectAttributes.addFlashAttribute("errorMessage", "Exam subject is not set. Please contact administrator.");
                return "redirect:/student/dashboard";
            }
            
            // Get questions for specific subject
            List<Question> allQuestions = questionRepository.findByExamIdAndSubject(examId, exam.getSubject());
            System.out.println("Questions Found for examId=" + examId + " and subject='" + exam.getSubject() + "': " + allQuestions.size());
            
            // If no questions found with subject, try without subject filter
            if (allQuestions.isEmpty()) {
                System.out.println("WARNING: No questions found with subject filter. Trying without subject...");
                allQuestions = questionRepository.findByExamId(examId);
                System.out.println("Questions Found for examId=" + examId + " (without subject filter): " + allQuestions.size());
            }
            
            if (allQuestions.isEmpty()) {
                System.out.println("ERROR: No questions found for exam ID: " + examId);
                redirectAttributes.addFlashAttribute("errorMessage", "No questions found for this exam! Please contact administrator.");
                return "redirect:/student/dashboard";
            }
            
            // Get random questions
            java.util.Collections.shuffle(allQuestions);
            int questionCount = Math.min(30, allQuestions.size());
            List<Question> questions = new ArrayList<>(allQuestions.subList(0, questionCount));
            
            System.out.println("SUCCESS: Questions available, returning exam page");
            System.out.println("Questions to display: " + questions.size());
            System.out.println("========================");
            
            // Store questions in session for submission
            session.setAttribute("examQuestions", questions);
            session.setAttribute("currentExamId", examId);
            
            model.addAttribute("exam", exam);
            model.addAttribute("questions", questions);
            model.addAttribute("user", user);
            
            return "modern_exam_interface";
            
        } catch (Exception e) {
            System.err.println("ERROR: Exception in startExam: " + e.getMessage());
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("errorMessage", "Error starting exam: " + e.getMessage());
            return "redirect:/student/dashboard";
        }
    }

    // API Endpoint for fetching questions via AJAX (for modern UI fallback)
    @GetMapping("/exam/questions/{examId}")
    @ResponseBody
    public Map<String, Object> getExamQuestions(@PathVariable int examId, HttpSession session) {
        Map<String, Object> resp = new java.util.HashMap<>();
        try {
            @SuppressWarnings("unchecked")
            List<Question> questions = (List<Question>) session.getAttribute("examQuestions");

            // If session doesn't have questions (e.g., refresh), fallback to DB
            if (questions == null || questions.isEmpty()) {
                Exam exam = examRepository.findById(examId).orElse(null);
                if (exam == null) {
                    resp.put("success", false);
                    resp.put("message", "Exam not found");
                    resp.put("questions", java.util.Collections.emptyList());
                    return resp;
                }
                List<Question> all = questionRepository.findByExamIdAndSubject(examId, exam.getSubject());
                if (all == null || all.isEmpty()) {
                    all = questionRepository.findByExamId(examId);
                }
                questions = all == null ? java.util.Collections.emptyList() : all;
                session.setAttribute("examQuestions", questions);
                session.setAttribute("currentExamId", examId);
            }

            resp.put("success", true);
            resp.put("message", "OK");
            resp.put("questions", questions);
            return resp;
        } catch (Exception e) {
            resp.put("success", false);
            resp.put("message", e.getMessage());
            resp.put("questions", java.util.Collections.emptyList());
            return resp;
        }
    }

    // Submit Exam
    @PostMapping("/exam/submit")
    @Transactional
    public String submitExam(@RequestParam int examId,
                             @RequestParam Map<String, String> allParams,
                             HttpSession session, RedirectAttributes redirectAttributes) {

        try {
            System.out.println("=== EXAM SUBMISSION STARTED ===");
            System.out.println("Exam ID: " + examId);
            System.out.println("All Params: " + allParams);
            
            User user = (User) session.getAttribute("user");
            if (user == null) {
                System.out.println("ERROR: User session is null");
                redirectAttributes.addFlashAttribute("errorMessage", "Session expired. Please login again.");
                return "redirect:/login";
            }
            
            System.out.println("User ID from session: " + user.getId());
            user = userRepository.findById(user.getId()).orElseThrow();
            System.out.println("User loaded from database: " + user.getName() + " (" + user.getEmail() + ")");
            System.out.println("User entity state - ID: " + user.getId() + ", Name: " + user.getName());
            
            Exam exam = examRepository.findById(examId)
                    .orElseThrow(() -> new RuntimeException("Exam not found with ID: " + examId));
            System.out.println("Exam loaded: " + exam.getExamName() + " (ID: " + exam.getId() + ")");
            System.out.println("Exam entity state - ID: " + exam.getId() + ", Name: " + exam.getExamName());
            
            List<Question> questions = (List<Question>) session.getAttribute("examQuestions");
            
            if (questions == null || questions.isEmpty()) {
                System.out.println("ERROR: No questions found in session");
                redirectAttributes.addFlashAttribute("errorMessage", "No questions found. Please start the exam again.");
                return "redirect:/student/dashboard";
            }
            
            System.out.println("Total questions: " + questions.size());

            int score = 0;
            int answeredCount = 0;
            for (Question q : questions) {
                String ans = allParams.get("answer" + q.getId());
                if (ans != null) {
                    answeredCount++;
                    if (ans.equalsIgnoreCase(q.getCorrectAnswer())) {
                        score++;
                    }
                    System.out.println("Question " + q.getId() + ": Answer=" + ans + ", Correct=" + q.getCorrectAnswer() + ", Match=" + ans.equalsIgnoreCase(q.getCorrectAnswer()));
                } else {
                    System.out.println("Question " + q.getId() + ": No answer provided");
                }
            }
            
            System.out.println("Total answered: " + answeredCount + " out of " + questions.size());
            System.out.println("Score: " + score + " out of " + questions.size());
            
            // Calculate total marks, obtained marks, percentage and status
            Integer totalMarks = questions.size();
            Integer obtainedMarks = score;
            Double percentage = (totalMarks != null && totalMarks > 0 && obtainedMarks != null) ? (obtainedMarks * 100.0) / totalMarks : 0.0;
            String status = (percentage != null && percentage >= 35) ? "PASS" : "FAIL";
            
            System.out.println("Calculated - Total: " + totalMarks + ", Obtained: " + obtainedMarks + ", Percentage: " + percentage + "%, Status: " + status);
            
            // Check if result already exists - if yes, prevent duplicate submission
            boolean alreadyExists = resultRepository.existsByUserAndExam(user, exam);
            if (alreadyExists) {
                System.out.println("WARNING: Result already exists for this user and exam. Preventing duplicate submission.");
                redirectAttributes.addFlashAttribute("errorMessage", "You have already submitted this exam. Result already exists.");
                return "redirect:/student/dashboard";
            }
            
            // Create and save new result
            Result result = new Result();
            
            // Ensure exam and user are properly set (they should be managed entities)
            result.setExam(exam);
            result.setUser(user);
            result.setScore(score);
            result.setTotalMarks(totalMarks);
            result.setObtainedMarks(obtainedMarks);
            result.setPercentage(percentage);
            result.setStatus(status);
            result.setExamDate(LocalDateTime.now());
            
            System.out.println("Creating new result object...");
            System.out.println("Result before save - Exam: " + (result.getExam() != null ? result.getExam().getId() : "NULL") + 
                             ", User: " + (result.getUser() != null ? result.getUser().getId() : "NULL") + 
                             ", Score: " + result.getScore() + 
                             ", Total: " + result.getTotalMarks() + 
                             ", Obtained: " + result.getObtainedMarks() + 
                             ", Percentage: " + result.getPercentage() + 
                             ", Status: " + result.getStatus() + 
                             ", ExamDate: " + result.getExamDate());
            
            // Save the result
            try {
                Result savedResult = resultRepository.save(result);
                System.out.println("Result saved successfully! Result ID: " + savedResult.getId());
                
                // Flush to ensure it's written to database immediately
                entityManager.flush();
                System.out.println("Database flushed - result should be committed");
                
                System.out.println("Verifying saved result - Exam: " + savedResult.getExam().getExamName() + ", User: " + savedResult.getUser().getName() + ", Score: " + savedResult.getScore());
                
                // Verify the result was actually saved by querying the database
                // First, clear the persistence context to force a fresh query
                entityManager.clear();
                
                Result verifyResult = resultRepository.findById(savedResult.getId()).orElse(null);
                if (verifyResult == null) {
                    System.err.println("ERROR: Result was not found after saving! This indicates a save failure.");
                    System.err.println("Attempted to find Result with ID: " + savedResult.getId());
                    
                    // Try to count all results
                    long totalResults = resultRepository.count();
                    System.err.println("Total results in database: " + totalResults);
                    
                    redirectAttributes.addFlashAttribute("errorMessage", "Error: Result was not saved properly. Please contact administrator.");
                    return "redirect:/student/dashboard";
                } else {
                    System.out.println("Verification successful - Result exists in database with ID: " + verifyResult.getId());
                    System.out.println("Verified Result - Exam: " + verifyResult.getExam().getExamName() + 
                                     ", User: " + verifyResult.getUser().getName() + 
                                     ", Score: " + verifyResult.getScore() + 
                                     "/" + verifyResult.getTotalMarks() + 
                                     ", Status: " + verifyResult.getStatus());
                    
                    // Also verify by user and exam
                    boolean existsCheck = resultRepository.existsByUserAndExam(user, exam);
                    System.out.println("existsByUserAndExam check: " + existsCheck);
                }
            } catch (Exception saveException) {
                System.err.println("EXCEPTION DURING SAVE: " + saveException.getMessage());
                saveException.printStackTrace();
                redirectAttributes.addFlashAttribute("errorMessage", "Error saving result: " + saveException.getMessage());
                return "redirect:/student/dashboard";
            }
            
            session.removeAttribute("examQuestions");
            redirectAttributes.addFlashAttribute("successMessage",
                    "Your exam has been submitted successfully! Score: " + score + "/" + totalMarks);
            
            // Ensure user session is maintained
            session.setAttribute("user", user);
            
            System.out.println("=== EXAM SUBMISSION COMPLETED SUCCESSFULLY ===");
            return "redirect:/student/dashboard";
        } catch (Exception e) {
            System.err.println("ERROR SUBMITTING EXAM: " + e.getMessage());
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("errorMessage", "Error submitting exam: " + e.getMessage());
            return "redirect:/student/dashboard";
        }
    }
    @GetMapping("/exam/list")
    public String listExams(HttpSession session, Model model){
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        
        // Refresh user from database
        user = userRepository.findById(user.getId()).orElseThrow();
        
        // Check if scheduled exam time has passed - if yes, cancel the exam
        if (user.getSelectedExam() != null && user.getExamScheduledDateTime() != null) {
            LocalDateTime now = LocalDateTime.now();
            // If scheduled time has passed (more than 2 hours), cancel the exam
            if (user.getExamScheduledDateTime().plusHours(2).isBefore(now)) {
                user.setSelectedExam(null);
                user.setExamScheduledDateTime(null);
                userRepository.save(user);
                model.addAttribute("errorMessage", "Your scheduled exam time has passed. Please register again to schedule a new exam.");
            }
        }
        
        // Show only the selected exam
        if (user.getSelectedExam() != null) {
            Exam selectedExam = examRepository.findById(user.getSelectedExam().getId()).orElse(null);
            model.addAttribute("selectedExam", selectedExam);
            model.addAttribute("scheduledDateTime", user.getExamScheduledDateTime());
            if (user.getExamScheduledDateTime() != null) {
                model.addAttribute("scheduledDateTimeFormatted", formatDateTimeWithAMPM(user.getExamScheduledDateTime()));
            }
            
            if (selectedExam != null) {
                boolean examCompleted = resultRepository.existsByUserAndExam(user, selectedExam);
                model.addAttribute("examCompleted", examCompleted);
            }
        }
        return "student_exam_list";
    }

    // View My Results
    @GetMapping("/results")
    public String viewMyResults(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        
        try {
            // Refresh user from database to ensure proper entity state
            user = userRepository.findById(user.getId()).orElseThrow();
            
            List<Result> results = resultRepository.findByUserOrderByExamDateDesc(user);
            model.addAttribute("results", results != null ? results : new ArrayList<>());
            model.addAttribute("user", user);
        } catch (Exception e) {
            model.addAttribute("results", new ArrayList<>());
            model.addAttribute("errorMessage", "Error loading results: " + e.getMessage());
        }

        return "student_results";
    }
}