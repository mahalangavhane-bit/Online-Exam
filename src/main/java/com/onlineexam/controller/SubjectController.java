
package com.onlineexam.controller;

import com.onlineexam.model.Exam;
import com.onlineexam.model.CourseSubjectMaster;
import com.onlineexam.repository.CourseSubjectMasterRepository;
import com.onlineexam.repository.ExamRepository;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;


@RestController
@RequestMapping("/api")
public class SubjectController {
    @Autowired
    private CourseSubjectMasterRepository courseSubjectRepo;
    
    @Autowired 
    private ExamRepository examRepository;
    
    @GetMapping("/courses")
    public List<String> getCourses(){
        return courseSubjectRepo.findDistinctCourseNames();
    }
    @GetMapping("/subjects")
    public List<String> 
            getSubjects(@RequestParam String courseName){
                return courseSubjectRepo.findSubjectsByCourseName(courseName);
            }

    @GetMapping("/subjects-full")
    public List<CourseSubjectMaster> getSubjectsFull(@RequestParam String courseName){
        return courseSubjectRepo.findByCourseNameOrderBySubjectName(courseName);
    }

    @GetMapping("/exam-subject")
    public String getSubjectByExam(@RequestParam Integer examId){
        return examRepository.findById(examId)
                .map(Exam::getSubject)
                .orElse("");
    }

    // New: return list of subjects for a given exam id
    @GetMapping("/exam-subjects")
    public List<String> getSubjectsByExamId(@RequestParam Integer examId){
        List<String> subjects = examRepository.findSubjectsByExamId(examId);
        return subjects == null ? java.util.Collections.emptyList() : subjects;
    }
    
}
