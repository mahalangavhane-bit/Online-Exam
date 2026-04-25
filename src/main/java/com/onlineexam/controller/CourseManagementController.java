package com.onlineexam.controller;

import com.onlineexam.model.CourseSubjectMaster;
import com.onlineexam.repository.CourseSubjectMasterRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/admin/courses")
public class CourseManagementController {

    @Autowired
    private CourseSubjectMasterRepository courseSubjectRepo;

    @GetMapping("/list")
    public String listCourses(Model model) {
        List<String> courses = courseSubjectRepo.findDistinctCourseNames();
        model.addAttribute("courses", courses);
        return "course_list";
    }

    @GetMapping("/subjects")
    public String listSubjects(@RequestParam String courseName, Model model) {
        List<CourseSubjectMaster> subjects = courseSubjectRepo.findByCourseNameOrderBySubjectName(courseName);
        model.addAttribute("courseName", courseName);
        model.addAttribute("subjects", subjects);
        return "subject_list";
    }

    @GetMapping("/all")
    public String listAll(Model model) {
        List<CourseSubjectMaster> allCourses = courseSubjectRepo.findAll();
        model.addAttribute("allCourses", allCourses);
        return "all_courses_subjects";
    }
}
