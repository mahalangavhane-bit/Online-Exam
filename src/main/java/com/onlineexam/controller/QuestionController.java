package com.onlineexam.controller;

import com.onlineexam.model.Question;
import com.onlineexam.repository.ExamRepository;
import com.onlineexam.repository.QuestionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.multipart.MultipartFile;

import java.util.ArrayList;
import java.util.Set;
import java.util.TreeSet;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.regex.Pattern;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;

@Controller
@RequestMapping("/admin/question")
public class QuestionController {

    @Autowired
    private QuestionRepository questionRepository;

    @Autowired
    private ExamRepository examRepository;

    @Autowired
    private com.onlineexam.repository.CourseSubjectMasterRepository courseSubjectMasterRepository;

    // LIST QUESTIONS WITH OPTIONAL EXAM FILTER
    @GetMapping("/list")
    public String listQuestions(
            @RequestParam(value = "examId", required = false) Integer examId,
            @RequestParam(value = "subject", required = false) String subject,
            Model model) {

        var exams = examRepository.findAll();
        List<Question> questions;
        
        if (examId != null && examId > 0) {
            if (subject != null && !subject.trim().isEmpty()) {
                questions = questionRepository.findByExamIdAndSubject(examId, subject);
            } else {
                questions = questionRepository.findByExamId(examId);
            }
        } else {
            questions = questionRepository.findAll();
        }

        // Get question summary by exam and subject
        Map<String, Map<String, Long>> questionSummary = new HashMap<>();
        Map<String, Integer> examIdMap = new HashMap<>();
        for (com.onlineexam.model.Exam exam : exams) {
            Map<String, Long> subjectCounts = new HashMap<>();
            List<String> subjects = examRepository.findSubjectsByExamName(exam.getExamName());
            for (String subj : subjects) {
                // Find exam by name and subject to get correct exam ID
                var examOpt = examRepository.findFirstByExamNameAndSubject(exam.getExamName(), subj);
                if (examOpt.isPresent()) {
                    int foundExamId = examOpt.get().getId();
                    long count = questionRepository.findByExamIdAndSubject(foundExamId, subj).size();
                    if (count > 0) {
                        subjectCounts.put(subj, count);
                        examIdMap.put(exam.getExamName() + "|" + subj, foundExamId);
                    }
                }
            }
            if (!subjectCounts.isEmpty()) {
                questionSummary.put(exam.getExamName(), subjectCounts);
            }
        }

        model.addAttribute("exams", exams);
        model.addAttribute("questions", questions);
        model.addAttribute("selectedExamId", examId);
        model.addAttribute("selectedSubject", subject);
        model.addAttribute("questionSummary", questionSummary);
        model.addAttribute("examIdMap", examIdMap);
        return "question_list";
    }

    // ENTRY POINT: CHOOSE ADD MODE
    @GetMapping("/add")
    public String chooseAddQuestionMode(Model model) {
        model.addAttribute("exams", examRepository.findAll());
        return "question_add_choice";
    }

    // OPEN SINGLE ADD QUESTION PAGE
    @GetMapping("/add/single")
    public String addQuestionPage(Model model) {
        model.addAttribute("question", new Question());
        model.addAttribute("exams", examRepository.findAll());
        // Provide exam names (strings) combining exams table and course-subject master so all options appear
        List<String> examListFromExams = examRepository.findDistinctExamNames();
        List<String> examListFromMaster = courseSubjectMasterRepository.findDistinctCourseNames();
        Set<String> merged = new TreeSet<>();
        if (examListFromExams != null) merged.addAll(examListFromExams);
        if (examListFromMaster != null) merged.addAll(examListFromMaster);
        List<String> examNames = new ArrayList<>(merged);
        model.addAttribute("examNames", examNames);
        // Provide full subject list so UI can preload all subjects if needed
        List<String> allSubjects = courseSubjectMasterRepository.findDistinctSubjectNames();
        model.addAttribute("allSubjects", allSubjects);
        return "add_questions"; 
    }

    // SAVE QUESTION
    @PostMapping("/save")
    @Transactional
    public String saveQuestion(
            @ModelAttribute Question question,
            @RequestParam(value = "examId", required = false) Integer examId,
            @RequestParam(value = "examName", required = false) String examName,
            @RequestParam(value = "subject", required = false) String subjectName,
            RedirectAttributes redirectAttributes) {

        try {
            System.out.println("=== QUESTION SAVE STARTED ===");
            System.out.println("Question Text: " + question.getQuestionText());
            System.out.println("Option A: " + question.getOptionA());
            System.out.println("Option B: " + question.getOptionB());
            System.out.println("Option C: " + question.getOptionC());
            System.out.println("Option D: " + question.getOptionD());
            System.out.println("Correct Answer: " + question.getCorrectAnswer());
            System.out.println("Subject (from form): " + subjectName);
            System.out.println("Exam ID: " + examId + ", Exam Name: " + examName);

            com.onlineexam.model.Exam exam = null;

            if (examId != null && examId > 0) {
                exam = examRepository.findById(examId)
                        .orElseThrow(() -> new RuntimeException("Exam not found with ID: " + examId));
            } else if (examName != null && !examName.isEmpty() && subjectName != null && !subjectName.isEmpty()) {
                exam = examRepository.findFirstByExamNameAndSubject(examName, subjectName)
                        .orElseGet(() -> {
                            com.onlineexam.model.Exam newExam = new com.onlineexam.model.Exam();
                            newExam.setExamName(examName);
                            newExam.setSubject(subjectName);
                            return examRepository.save(newExam);
                        });
            } else {
                redirectAttributes.addFlashAttribute("message", "Please select an exam and subject!");
                return "redirect:/admin/question/add/single";
            }

            System.out.println("Exam resolved: " + exam.getExamName() + " (ID: " + exam.getId() + ")");

            question.setExam(exam);
            
            // Ensure subject is set if not provided in the question object
            if (question.getSubject() == null || question.getSubject().trim().isEmpty()) {
                question.setSubject(subjectName != null && !subjectName.isBlank() ? subjectName : exam.getSubject());
                System.out.println("Subject set from form/exam: " + question.getSubject());
            }

            System.out.println("Saving question to database...");
            Question savedQuestion = questionRepository.save(question);
            System.out.println("Question saved successfully! Question ID: " + savedQuestion.getId());
            
            // Verify the question was actually saved
            Question verifyQuestion = questionRepository.findById(savedQuestion.getId()).orElse(null);
            if (verifyQuestion == null) {
                System.err.println("ERROR: Question was not found after saving! This indicates a save failure.");
                redirectAttributes.addFlashAttribute("message", "Error: Question was not saved properly. Please try again.");
                return "redirect:/admin/question/add/single";
            } else {
                System.out.println("Verification successful - Question exists in database with ID: " + verifyQuestion.getId());
                System.out.println("Question details - Text: " + verifyQuestion.getQuestionText() + ", Exam: " + verifyQuestion.getExam().getExamName());
            }

            redirectAttributes.addFlashAttribute("message", "Question added successfully! (ID: " + savedQuestion.getId() + ")");
            System.out.println("=== QUESTION SAVE COMPLETED SUCCESSFULLY ===");
            // Redirect to list page to show the saved question
            return "redirect:/admin/question/list?examId=" + exam.getId();
        } catch (Exception e) {
            System.err.println("ERROR SAVING QUESTION: " + e.getMessage());
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("message", "Error saving question: " + e.getMessage());
            return "redirect:/admin/question/add/single";
        }
    }

    // OPEN BULK UPLOAD PAGE
    @GetMapping("/add/bulk")
    public String bulkUploadPage(Model model) {
        model.addAttribute("exams", examRepository.findAll());

        // Provide exam names (strings) combining exams table and course-subject master so upload UI matches registration
        List<String> examListFromExams = examRepository.findDistinctExamNames();
        List<String> examListFromMaster = courseSubjectMasterRepository.findDistinctCourseNames();
        Set<String> merged = new TreeSet<>();
        if (examListFromExams != null) merged.addAll(examListFromExams);
        if (examListFromMaster != null) merged.addAll(examListFromMaster);
        List<String> examNames = new ArrayList<>(merged);
        model.addAttribute("examNames", examNames);

        // Provide full subject list so UI can preload subjects if needed
        List<String> allSubjects = courseSubjectMasterRepository.findDistinctSubjectNames();
        model.addAttribute("allSubjects", allSubjects);
        
        // Get question summary to show existing questions
        Map<String, Map<String, Long>> questionSummary = new HashMap<>();
        Map<String, Integer> examIdMap = new HashMap<>();
        var allExams = examRepository.findAll();
        for (com.onlineexam.model.Exam exam : allExams) {
            Map<String, Long> subjectCounts = new HashMap<>();
            List<String> subjects = examRepository.findSubjectsByExamName(exam.getExamName());
            for (String subj : subjects) {
                var examOpt = examRepository.findFirstByExamNameAndSubject(exam.getExamName(), subj);
                if (examOpt.isPresent()) {
                    int foundExamId = examOpt.get().getId();
                    long count = questionRepository.findByExamIdAndSubject(foundExamId, subj).size();
                    if (count > 0) {
                        subjectCounts.put(subj, count);
                        examIdMap.put(exam.getExamName() + "|" + subj, foundExamId);
                    }
                }
            }
            if (!subjectCounts.isEmpty()) {
                questionSummary.put(exam.getExamName(), subjectCounts);
            }
        }
        model.addAttribute("questionSummary", questionSummary);
        model.addAttribute("examIdMap", examIdMap);

        return "upload_questions_pdf";
    }

    // HANDLE PDF UPLOAD
    @PostMapping("/upload-pdf")
    @Transactional
    public String uploadPdfQuestions(@RequestParam("pdf") MultipartFile pdfFile,
                                     @RequestParam(value = "examId", required = false) Integer examId,
                                     @RequestParam(value = "examName", required = false) String examName,
                                     @RequestParam(value = "subject", required = false) String subject,
                                     @RequestParam(value = "duration", required = false) Integer duration,
                                     RedirectAttributes redirectAttributes) {

        try {
            System.out.println("=== PDF UPLOAD STARTED ===");
            System.out.println("PDF File Name: " + (pdfFile != null ? pdfFile.getOriginalFilename() : "NULL"));
            System.out.println("PDF File Size: " + (pdfFile != null ? pdfFile.getSize() : 0) + " bytes");
            System.out.println("Exam ID: " + examId + ", examName: " + examName);
            System.out.println("Subject: " + subject);
            if (pdfFile == null || pdfFile.isEmpty()) {
                System.out.println("ERROR: PDF file is null or empty");
                redirectAttributes.addFlashAttribute("message", "Please select a PDF file.");
                return "redirect:/admin/question/add/bulk";
            }

            // If examId not provided from client, attempt to resolve using examName/subject
            if (examId == null) {
                if (examName != null && !examName.isBlank()) {
                    // try exact match by name+subject
                    Integer resolvedId = null;
                    if (subject != null && !subject.isBlank()) {
                        var opt = examRepository.findFirstByExamNameAndSubject(examName, subject);
                        if (opt.isPresent()) {
                            resolvedId = opt.get().getId();
                        } else {
                            // create the exam if not present for this name+subject
                            com.onlineexam.model.Exam newExam = new com.onlineexam.model.Exam();
                            newExam.setExamName(examName);
                            newExam.setSubject(subject);
                            // set duration if provided
                            if (duration != null && duration > 0) {
                                newExam.setDurationMinutes(duration);
                                newExam.setDuration(duration);
                            }
                            com.onlineexam.model.Exam savedExam = examRepository.save(newExam);
                            resolvedId = savedExam.getId();
                            System.out.println("Created new exam for name/subject: " + examName + " / " + subject + " (ID: " + resolvedId + ")");
                        }
                    }
                    // fallback: find any exam with that name (if subject was empty)
                    if (resolvedId == null) {
                        List<com.onlineexam.model.Exam> exams = examRepository.findAll();
                        for (com.onlineexam.model.Exam e : exams) {
                            if (e.getExamName().equals(examName)) {
                                resolvedId = e.getId();
                                break;
                            }
                        }
                    }
                    if (resolvedId != null) {
                        examId = resolvedId;
                        System.out.println("Resolved examId from examName/subject: " + examId);
                    }
                }
            }

            if (examId == null) {
                System.out.println("ERROR: Exam ID is null after resolution attempts");
                redirectAttributes.addFlashAttribute("message", "Please select an Exam Name and Subject (or choose All Exams) before uploading.");
                return "redirect:/admin/question/add/bulk";
            }

            List<com.onlineexam.model.Exam> targetExams = new ArrayList<>();
            if (examId != null) {
                final Integer idForLookup = examId;
                var exam = examRepository.findById(idForLookup)
                        .orElseThrow(() -> new RuntimeException("Exam not found with ID: " + idForLookup));
                targetExams.add(exam);
                System.out.println("Exam found: " + exam.getExamName() + " (ID: " + exam.getId() + ")");
            } else {
                redirectAttributes.addFlashAttribute("message", "Please select an Exam Name and Subject before uploading.");
                return "redirect:/admin/question/add/bulk";
            }

            int imported = 0;
            int skipped = 0;
            List<String> errors = new ArrayList<>();

            try (PDDocument document = PDDocument.load(pdfFile.getInputStream())) {
                PDFTextStripper stripper = new PDFTextStripper();
                String text = stripper.getText(document);
                System.out.println("PDF text extracted. Length: " + text.length() + " characters");

                // Parse questions robustly from the extracted text (line-based parsing)
                List<Question> parsedQuestions = parseQuestionsFromText(text, subject, targetExams.get(0), errors);
                System.out.println("Parsed questions count: " + parsedQuestions.size());

                // Save parsed questions into each target exam (usually only one exam)
                for (com.onlineexam.model.Exam targetExam : targetExams) {
                    System.out.println("Importing into exam: " + targetExam.getExamName() + " (ID: " + targetExam.getId() + ")");
                    for (Question proto : parsedQuestions) {
                        Question q = new Question();
                        q.setQuestionText(proto.getQuestionText());
                        q.setOptionA(proto.getOptionA());
                        q.setOptionB(proto.getOptionB());
                        q.setOptionC(proto.getOptionC());
                        q.setOptionD(proto.getOptionD());
                        q.setCorrectAnswer(proto.getCorrectAnswer());
                        q.setExam(targetExam);
                        q.setSubject(proto.getSubject() != null && !proto.getSubject().isBlank() ? proto.getSubject() : targetExam.getSubject());
                        Question savedQuestion = questionRepository.save(q);
                        imported++;
                    }
                    // update exam total questions
                    targetExam.setTotalQuestions(targetExam.getTotalQuestions() + parsedQuestions.size());
                    if (duration != null && duration > 0) {
                        targetExam.setDurationMinutes(duration);
                        targetExam.setDuration(duration);
                    }
                    examRepository.save(targetExam);
                }
            } catch (IOException e) {
                System.err.println("ERROR READING PDF: " + e.getMessage());
                e.printStackTrace();
                redirectAttributes.addFlashAttribute("message", "Failed to read PDF: " + e.getMessage());
                return "redirect:/admin/question/add/bulk";
            }

            String summary = "Successfully imported " + imported + " question(s)";
            if (targetExams.size() == 1) {
                summary += " to exam: " + (targetExams.get(0) != null ? targetExams.get(0).getExamName() : "(unknown)") + ".";
            } else {
                summary += " across " + targetExams.size() + " exams.";
            }
            if (skipped > 0) {
                summary += " Skipped " + skipped + " invalid question block(s).";
            }
            if (!errors.isEmpty() && errors.size() <= 5) {
                summary += " Errors: " + String.join("; ", errors);
            } else if (!errors.isEmpty()) {
                summary += " (" + errors.size() + " errors occurred)";
            }

            System.out.println("=== PDF UPLOAD COMPLETED ===");
            System.out.println("Summary: " + summary);

            redirectAttributes.addFlashAttribute("message", summary);
            // Redirect to the question list filtered for the exam so uploaded questions are immediately visible
            return "redirect:/admin/question/list?examId=" + examId;
        } catch (Exception e) {
            System.err.println("ERROR IN PDF UPLOAD: " + e.getMessage());
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("message", "Error uploading PDF: " + e.getMessage());
            return "redirect:/admin/question/add/bulk";
        }
    }

    private Question parseQuestionBlock(String block, String subject, com.onlineexam.model.Exam exam, List<String> errors) {
        List<String> lines = Arrays.stream(block.split("\\r?\\n"))
                .map(String::trim)
                .filter(s -> !s.isBlank())
                .toList();

        if (lines.size() < 5) {
            errors.add("Not enough lines for question block");
            return null;
        }

        String questionText = lines.get(0);
        String optionA = extractOption(lines.get(1));
        String optionB = extractOption(lines.get(2));
        String optionC = extractOption(lines.get(3));
        String optionD = extractOption(lines.get(4));
        String correct = lines.size() > 5 ? extractOption(lines.get(5)) : null;

        if (optionA == null || optionB == null || optionC == null || optionD == null) {
            errors.add("Options missing/invalid for: " + questionText);
            return null;
        }

        Question q = new Question();
        q.setQuestionText(questionText);
        q.setOptionA(optionA);
        q.setOptionB(optionB);
        q.setOptionC(optionC);
        q.setOptionD(optionD);
        q.setCorrectAnswer(correct != null ? correct : optionA); // default to first option if not provided
        q.setSubject(subject != null && !subject.isBlank() ? subject : exam.getSubject());
        q.setExam(exam);
        return q;
    }

    /**
     * New robust parser: parse the full text and extract questions by scanning lines
     */
    private List<Question> parseQuestionsFromText(String text, String subject, com.onlineexam.model.Exam exam, List<String> errors) {
        List<String> lines = Arrays.stream(text.split("\\r?\\n"))
                .map(String::trim)
                .filter(s -> !s.isBlank())
                .toList();
        List<Question> questions = new ArrayList<>();

        int i = 0;
        while (i < lines.size()) {
            // Accumulate question lines until we encounter an option-prefixed line (A))
            StringBuilder qBuilder = new StringBuilder();
            while (i < lines.size() && !OPTION_PREFIX.matcher(lines.get(i)).find()) {
                if (qBuilder.length() > 0) qBuilder.append(' ');
                qBuilder.append(lines.get(i));
                i++;
            }
            if (i >= lines.size()) break; // no options found after question text

            String questionText = qBuilder.toString();

            // Collect next four option lines (A,B,C,D). If they are not found as separate lines, fail this question.
            List<String> optionLines = new ArrayList<>();
            for (int opt = 0; opt < 4 && i < lines.size(); ) {
                String ln = lines.get(i);
                if (OPTION_PREFIX.matcher(ln).find()) {
                    optionLines.add(ln);
                    i++;
                    opt++;
                } else {
                    // line does not start with expected option prefix, stop collecting
                    break;
                }
            }

            if (optionLines.size() < 4) {
                errors.add("Options missing/invalid for: " + questionText);
                // try to continue from next line
                continue;
            }

            String optionA = extractOption(optionLines.get(0));
            String optionB = extractOption(optionLines.get(1));
            String optionC = extractOption(optionLines.get(2));
            String optionD = extractOption(optionLines.get(3));

            String correct = null;
            // Optional correct answer line
            if (i < lines.size()) {
                String next = lines.get(i);
                if (next.length() <= 4 && next.matches("^[A-Da-d]$|^[A-Da-d][\\).:-]$")) {
                    correct = extractOption(next);
                    i++;
                } else if (next.toLowerCase().startsWith("answer")) {
                    String after = next.replaceAll("(?i)answer[:\\s]*", "");
                    correct = extractOption(after);
                    i++;
                }
            }

            Question q = new Question();
            q.setQuestionText(questionText);
            q.setOptionA(optionA);
            q.setOptionB(optionB);
            q.setOptionC(optionC);
            q.setOptionD(optionD);
            q.setCorrectAnswer(correct != null ? correct : optionA);
            
            // Parse subject from question text if it's a combined exam PDF
            String parsedSubject = parseSubjectFromQuestion(questionText);
            q.setSubject(parsedSubject != null ? parsedSubject : (subject != null && !subject.isBlank() ? subject : exam.getSubject()));
            // Do not set exam here; caller will set it when saving
            questions.add(q);
        }

        return questions;
    }

    private static final Pattern OPTION_PREFIX = Pattern.compile("^[A-Da-d][\\).:-]\\s*");

    private String extractOption(String raw) {
        if (raw == null) return null;
        String cleaned = OPTION_PREFIX.matcher(raw).replaceFirst("").trim();
        return cleaned.isEmpty() ? null : cleaned;
    }

    private String parseSubjectFromQuestion(String questionText) {
        if (questionText == null || questionText.isBlank()) return null;
        
        // Check for subject headers in the question text
        if (questionText.toUpperCase().contains("HTML") || questionText.toUpperCase().contains("CSS")) {
            return "HTML AND CSS";
        } else if (questionText.toUpperCase().contains("JAVASCRIPT")) {
            return "JAVASCRIPT";
        } else if (questionText.toUpperCase().contains("PYTHON")) {
            return "PYTHON";
        } else if (questionText.toUpperCase().contains("JAVA") && !questionText.toUpperCase().contains("JAVASCRIPT")) {
            return "CORE JAVA";
        } else if (questionText.toUpperCase().contains("C#") || questionText.toUpperCase().contains("C SHARP")) {
            return "C#. NET";
        } else if (questionText.toUpperCase().contains("C++") || questionText.toUpperCase().contains("C PLUS PLUS")) {
            return "C++ PROGRAMING";
        } else if (questionText.toUpperCase().contains("PHP")) {
            return "PHP";
        } else if (questionText.toUpperCase().contains("MYSQL") || questionText.toUpperCase().contains("SQL")) {
            return "MYSQL";
        } else if (questionText.toUpperCase().contains("BOOTSTRAP")) {
            return "BOOTSTRAP";
        } else if (questionText.toUpperCase().contains("REACT")) {
            return "REACT JS";
        } else if (questionText.toUpperCase().contains("NODE")) {
            return "NODE JS";
        } else if (questionText.toUpperCase().contains("ANGULAR")) {
            return "ANGULAR JS";
        } else if (questionText.toUpperCase().contains("MONGODB")) {
            return "MONGODB";
        } else if (questionText.toUpperCase().contains("ORACLE")) {
            return "ORACLE";
        } else if (questionText.toUpperCase().contains("PL/SQL") || questionText.toUpperCase().contains("PLSQL")) {
            return "PL/SQL";
        } else if (questionText.toUpperCase().contains("DBMS")) {
            return "DBMS(THEORY)";
        } else if (questionText.toUpperCase().contains("DATA STRUCTURE")) {
            return "DATA STRUCTURE";
        } else if (questionText.toUpperCase().contains("STATISTICS")) {
            return "STATISTICS";
        } else if (questionText.toUpperCase().contains("TYPING")) {
            return "TYPING";
        } else if (questionText.toUpperCase().contains("EXCEL")) {
            return "MS EXCEL";
        } else if (questionText.toUpperCase().contains("WORD")) {
            return "MS WORD";
        } else if (questionText.toUpperCase().contains("POWER POINT") || questionText.toUpperCase().contains("POWERPOINT")) {
            return "MS POWER POINT AND ACCESS";
        }
        
        return null;
    }

    @GetMapping("/exam-id")
    @ResponseBody
    public Integer getExamIdByNameAndSubject(@RequestParam String examName, @RequestParam String subject){
        if(examName == null || examName.isBlank()) return 0;
        // If subject is empty string, try to find any exam with that name (pick first)
        if(subject == null) subject = "";
        var opt = examRepository.findFirstByExamNameAndSubject(examName, subject);
        if(opt.isPresent()) return opt.get().getId();
        // fallback: try to find any exam with that name using available distinct names and first subject match
        List<com.onlineexam.model.Exam> exams = examRepository.findAll();
        for(com.onlineexam.model.Exam e : exams){
            if(e.getExamName().equals(examName)) return e.getId();
        }
        return 0;
    }

    @PostMapping("/delete/{id}")
    public String deleteQuestion(@PathVariable int id,
                                 @RequestParam(value = "examId", required = false) Integer examId,
                                 @RequestParam(value = "subject", required = false) String subject,
                                 RedirectAttributes redirectAttributes) {
        if (!questionRepository.existsById(id)) {
            redirectAttributes.addFlashAttribute("message", "Question not found.");
        } else {
            questionRepository.deleteById(id);
            redirectAttributes.addFlashAttribute("message", "Question deleted successfully.");
        }
        String redirectUrl = "redirect:/admin/question/list";
        if (examId != null) {
            redirectUrl += "?examId=" + examId;
            if (subject != null && !subject.trim().isEmpty()) {
                redirectUrl += "&subject=" + java.net.URLEncoder.encode(subject, java.nio.charset.StandardCharsets.UTF_8);
            }
        }
        return redirectUrl;
    }
    
    // DELETE ALL QUESTIONS BY EXAM AND SUBJECT
    @PostMapping("/delete-by-exam-subject")
    public String deleteQuestionsByExamAndSubject(
            @RequestParam int examId,
            @RequestParam String subject,
            RedirectAttributes redirectAttributes) {
        try {
            List<Question> questions = questionRepository.findByExamIdAndSubject(examId, subject);
            int count = questions.size();
            if (count > 0) {
                questionRepository.deleteAll(questions);
                redirectAttributes.addFlashAttribute("message", 
                    "Successfully deleted " + count + " question(s) for " + subject + ".");
            } else {
                redirectAttributes.addFlashAttribute("message", 
                    "No questions found for this exam and subject.");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("message", 
                "Error deleting questions: " + e.getMessage());
        }
        return "redirect:/admin/question/list?examId=" + examId + "&subject=" + 
               java.net.URLEncoder.encode(subject, java.nio.charset.StandardCharsets.UTF_8);
    }
    
    // QUESTION SUMMARY PAGE
    @GetMapping("/summary")
    public String questionSummary(Model model) {
        var exams = examRepository.findAll();
        Map<String, Map<String, Long>> questionSummary = new HashMap<>();
        Map<String, Integer> examIdMap = new HashMap<>();
        
        for (com.onlineexam.model.Exam exam : exams) {
            Map<String, Long> subjectCounts = new HashMap<>();
            List<String> subjects = examRepository.findSubjectsByExamName(exam.getExamName());
            for (String subj : subjects) {
                // Find exam by name and subject to get correct exam ID
                var examOpt = examRepository.findFirstByExamNameAndSubject(exam.getExamName(), subj);
                if (examOpt.isPresent()) {
                    int examId = examOpt.get().getId();
                    long count = questionRepository.findByExamIdAndSubject(examId, subj).size();
                    if (count > 0) {
                        subjectCounts.put(subj, count);
                        examIdMap.put(exam.getExamName() + "|" + subj, examId);
                    }
                }
            }
            if (!subjectCounts.isEmpty()) {
                questionSummary.put(exam.getExamName(), subjectCounts);
            }
        }
        
        model.addAttribute("questionSummary", questionSummary);
        model.addAttribute("examIdMap", examIdMap);
        return "question_summary";
    }
}