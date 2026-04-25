package com.onlineexam.controller;

import com.onlineexam.model.Exam;
import com.onlineexam.model.Question;
import com.onlineexam.model.Result;
import com.onlineexam.model.User;
import com.onlineexam.model.UserActivity;
import com.onlineexam.repository.CourseSubjectMasterRepository;
import com.onlineexam.repository.ExamRepository;
import com.onlineexam.repository.ResultRepository;
import com.onlineexam.repository.UserActivityRepository;
import com.onlineexam.repository.UserRepository;
import com.onlineexam.repository.QuestionRepository;
import jakarta.servlet.http.HttpSession;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin")
public class AdminController {
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private UserActivityRepository activityRepo;

    @Autowired
    private ExamRepository examRepository;

    @Autowired
    private ResultRepository resultRepository;
    
    @Autowired
    private CourseSubjectMasterRepository courseSubjectRepo;
    
    @Autowired
    private QuestionRepository questionRepository;

    // API Endpoints for admin functionality
    @GetMapping("/api/exams")
    @ResponseBody
    public List<Exam> getExamsApi() {
        return examRepository.findAll();
    }
    
    @PostMapping("/api/exams")
    @ResponseBody
    public Exam createExamApi(@RequestBody Exam exam) {
        return examRepository.save(exam);
    }
    
    @GetMapping("/api/questions")
    @ResponseBody
    public List<Question> getQuestionsApi() {
        return questionRepository.findAll();
    }

    @GetMapping("/exams")
    public String listExams(Model model) {
        model.addAttribute("exams", examRepository.findAll());
        return "exam_list";
    }

    @PostMapping("/exam/delete/{id}")
    public String deleteExam(@PathVariable int id, RedirectAttributes redirectAttributes) {
        Exam exam = examRepository.findById(id).orElse(null);
        if (exam == null) {
            redirectAttributes.addFlashAttribute("message", "Exam not found.");
            return "redirect:/admin/exams";
        }
        examRepository.delete(exam);
        redirectAttributes.addFlashAttribute("message", "Exam deleted successfully.");
        return "redirect:/admin/exams";
    }

    @GetMapping("/login")
    public String adminLoginPage(Model model, @RequestParam(required = false) String error) {
        if (error != null) {
            model.addAttribute("errorMessage", error);
        }
        return "admin_login";
    }
    
    @PostMapping("/login")
    public String adminLogin(@RequestParam String email, 
                            @RequestParam String password, 
                            HttpSession session,
                            Model model) {
        
        System.out.println("=== ADMIN LOGIN METHOD CALLED ===");
        System.out.println("Email: " + email);
        System.out.println("Password provided: " + (password != null ? "YES" : "NO"));
        
        User user = userRepository.findByEmail(email);
        
        if (user == null) {
            System.out.println("ERROR: User not found: " + email);
            model.addAttribute("errorMessage", "Invalid email or password!");
            return "admin_login";
        }
        
        System.out.println("User found: " + user.getName());
        System.out.println("User role: " + user.getRole());
        System.out.println("Password match: " + password.equals(user.getPassword()));
        
        if (!password.equals(user.getPassword())) {
            System.out.println("ERROR: Password mismatch");
            model.addAttribute("errorMessage", "Invalid email or password!");
            return "admin_login";
        }
        
        if (!user.getRole().equals("ADMIN")) {
            System.out.println("ERROR: Not admin role: " + user.getRole());
            model.addAttribute("errorMessage", "Access denied! This is an Admin-only login page.");
            return "admin_login";
        }
        
        System.out.println("SUCCESS: Admin authentication successful");
        
        // Set user in session BEFORE any other operations
        session.setAttribute("user", user);
        session.setAttribute("loggedInUser", user);
        System.out.println("Session user set: " + user.getName());
        
        // Create activity record
        UserActivity activity = new UserActivity();
        activity.setUser(user);
        activity.setLoginTime(LocalDateTime.now());
        activityRepo.save(activity);
        session.setAttribute("activityId", activity.getId());
        System.out.println("Activity saved with ID: " + activity.getId());
        
        System.out.println("Redirecting to admin dashboard...");
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/dashboard")
    public String adminDashboard() {
        return "AdminDashboard";
    }

    @GetMapping("/activity")
    public String viewActivity(Model model) {
        model.addAttribute("activities", activityRepo.findAll());
        
        // Debug: Count records with different states
        List<UserActivity> all = activityRepo.findAll();
        long withLogoutTime = all.stream().filter(a -> a.getLogoutTime() != null).count();
        long withLogoutTimeButNoType = all.stream()
            .filter(a -> a.getLogoutTime() != null && 
                   (a.getLogoutType() == null || a.getLogoutType().trim().isEmpty() || a.getLogoutType().equals("-")))
            .count();
        long withLogoutType = all.stream().filter(a -> a.getLogoutType() != null && !a.getLogoutType().trim().isEmpty() && !a.getLogoutType().equals("-")).count();
        
        System.out.println("Total activities: " + all.size());
        System.out.println("With logout_time: " + withLogoutTime);
        System.out.println("With logout_time but no type: " + withLogoutTimeButNoType);
        System.out.println("With logout_type: " + withLogoutType);
        
        return "activity_list";
    }
    
    @GetMapping("/activity/update-logout-types")
    public String updateLogoutTypes(RedirectAttributes redirectAttributes) {
        try {
            // Get ALL records first
            List<UserActivity> allActivities = activityRepo.findAll();
            int updatedCount = 0;
            int skippedCount = 0;
            int errorCount = 0;
            int totalWithLogoutTime = 0;
            
            System.out.println("=== Starting Logout Type Update ===");
            System.out.println("Total records in database: " + allActivities.size());
            
            for (UserActivity activity : allActivities) {
                try {
                    // Only process records that have logout_time
                    if (activity.getLogoutTime() != null) {
                        totalWithLogoutTime++;
                        String currentLogoutType = activity.getLogoutType();
                        
                        // Check if logout_type needs to be set
                        // Handle null, empty string, "-", or whitespace
                        boolean needsUpdate = false;
                        if (currentLogoutType == null) {
                            needsUpdate = true;
                        } else {
                            String trimmed = currentLogoutType.trim();
                            if (trimmed.isEmpty() || trimmed.equals("-") || trimmed.equals("null")) {
                                needsUpdate = true;
                            }
                        }
                        
                        if (needsUpdate) {
                            String logoutType = determineLogoutType(activity);
                            
                            if (logoutType != null && !logoutType.isEmpty()) {
                                activity.setLogoutType(logoutType);
                                activityRepo.saveAndFlush(activity);
                                updatedCount++;
                                
                                if (updatedCount % 50 == 0) {
                                    System.out.println("Progress: Updated " + updatedCount + " records so far...");
                                }
                            } else {
                                System.out.println("Warning: Could not determine logout type for activity ID " + activity.getId());
                            }
                        } else {
                            skippedCount++; // Already has logout_type
                        }
                    }
                } catch (Exception e) {
                    errorCount++;
                    System.err.println("Error updating activity ID " + activity.getId() + ": " + e.getMessage());
                    e.printStackTrace();
                }
            }
            
            System.out.println("=== Update Complete ===");
            System.out.println("Total with logout_time: " + totalWithLogoutTime);
            System.out.println("Updated: " + updatedCount);
            System.out.println("Skipped (already had type): " + skippedCount);
            System.out.println("Errors: " + errorCount);
            
            String message = "Updated " + updatedCount + " activity records with logout types. ";
            if (skippedCount > 0) {
                message += "Skipped " + skippedCount + " records that already had logout types. ";
            }
            if (errorCount > 0) {
                message += "Errors: " + errorCount + " records.";
            }
            if (updatedCount == 0 && totalWithLogoutTime > 0) {
                message += " Note: Found " + totalWithLogoutTime + " records with logout_time. Check console logs for details.";
            }
            
            redirectAttributes.addFlashAttribute("message", message);
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Error updating logout types: " + e.getMessage());
            e.printStackTrace();
        }
        return "redirect:/admin/activity";
    }
    
    private String determineLogoutType(UserActivity activity) {
        if (activity.getLogoutTime() == null) {
            return null;
        }
        
        // Check if logout_time matches common auto-logout time (29-12-2025 00:37)
        if (activity.getLogoutTime().getYear() == 2025 && 
            activity.getLogoutTime().getMonthValue() == 12 &&
            activity.getLogoutTime().getDayOfMonth() == 29 &&
            activity.getLogoutTime().getHour() == 0 &&
            activity.getLogoutTime().getMinute() == 37) {
            return "AUTO_LOGOUT";
        } 
        // Check if logout_time is very close to login_time (within 5 minutes) - likely USER_LOGOUT
        else if (activity.getLoginTime() != null) {
            long secondsBetween = java.time.Duration.between(activity.getLoginTime(), activity.getLogoutTime()).getSeconds();
            
            // If logout_time equals login_time or within 5 minutes, it's USER_LOGOUT
            if (secondsBetween <= 300) { // 5 minutes = 300 seconds
                return "USER_LOGOUT";
            } else {
                // Default to SYSTEM_LOGOUT for others
                return "SYSTEM_LOGOUT";
            }
        } else {
            return "SYSTEM_LOGOUT";
        }
    }

    @GetMapping("/exam/add")
    public String addExamPage(Model model) {
        model.addAttribute("exam", new Exam());
        // use simple form (admin types exam name and subject)
        return "add_exam";
    }

    @PostMapping("/exam/save")
    public String saveExam(@ModelAttribute Exam exam, 
                          @RequestParam(value = "subject", required = false) String subjectName,
                          @RequestParam(value = "duration", required = false) Integer duration,
                          RedirectAttributes redirectAttributes) {
        
        if (duration != null) {
            exam.setDurationMinutes(duration);
            exam.setDuration(duration);
        }
        // set subject text if provided
        if(subjectName != null && !subjectName.trim().isEmpty()){
            exam.setSubject(subjectName.trim());
        }
        // ensure subjectId is null when using text-based subjects
        exam.setSubjectId(null);
        examRepository.save(exam);
        redirectAttributes.addFlashAttribute("message","Exam added successfully!");
        return "redirect:/admin/exam/add";
    }

    @GetMapping("/results")
    public String viewAllResults(Model model) {
        try {
            List<Result> results = resultRepository.findAllByOrderByExamDateDesc();
            model.addAttribute("results", results != null ? results : new ArrayList<>());
        } catch (Exception e) {
            model.addAttribute("results", new ArrayList<>());
            model.addAttribute("errorMessage", "Error loading results: " + e.getMessage());
        }
        return "admin_results";
    }

    // Legacy route (renamed) to avoid collision with CourseManagementController
    @GetMapping("/courses/list-admin")
    public String viewCourses(Model model) {
        try {
            model.addAttribute("courses", courseSubjectRepo.findAll());
        } catch (Exception e) {
            model.addAttribute("courses", new ArrayList<>());
            model.addAttribute("error", "Error loading courses: " + e.getMessage());
        }
        return "course_list";
    }

    // Legacy route (renamed) to avoid collision with QuestionController#questionSummary at /admin/question/summary
    @GetMapping("/question/summary-legacy")
    public String questionSummary(Model model) {
        try {
            // Get all questions grouped by subject
            List<Question> questions = questionRepository.findAll();
            model.addAttribute("questions", questions);
            model.addAttribute("totalQuestions", questions.size());
        } catch (Exception e) {
            model.addAttribute("questions", new ArrayList<>());
            model.addAttribute("totalQuestions", 0);
            model.addAttribute("error", "Error loading questions: " + e.getMessage());
        }
        return "question_summary";
    }

    @GetMapping("/logout")
    public String adminLogout(HttpSession session, RedirectAttributes redirectAttributes) {
        Integer activityId = (Integer) 
                session.getAttribute("activityId");
        if(activityId != null){
            try {
                UserActivity activity = activityRepo.findById(activityId).orElse(null);
                if(activity != null){
                    // Always update if logout_time is null, or if logout_type is null but logout_time is set
                    if(activity.getLogoutTime() == null || activity.getLogoutType() == null){
                        if(activity.getLogoutTime() == null){
                            activity.setLogoutTime(LocalDateTime.now());
                        }
                        activity.setLogoutType("USER_LOGOUT");
                        activityRepo.saveAndFlush(activity); // Ensure the save is committed before session invalidate
                        System.out.println("Admin Logout: Updated activity ID " + activityId + " with USER_LOGOUT");
                        
                        // Remove activityId from session to prevent SessionListener from processing it
                        session.removeAttribute("activityId");
                    }
                }
            } catch (Exception e) {
                System.err.println("Error updating logout activity: " + e.getMessage());
                e.printStackTrace();
            }
        } else {
            System.out.println("Admin Logout: No activityId found in session");
        }
        session.invalidate();
        return "redirect:/admin/login";
    }
    @GetMapping("/question/add-legacy")
    public String addQuestionPageLegacy(Model model){
        // Legacy mapping renamed to avoid conflict with QuestionController.
        // Redirect to the new question add choice page handled by QuestionController.
        return "redirect:/admin/question/add";
    }

}