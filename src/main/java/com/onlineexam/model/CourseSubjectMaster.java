package com.onlineexam.model;

import jakarta.persistence.*;

@Entity
@Table(name = "subject")
public class CourseSubjectMaster {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    
    @Column(name = "coursename")
    private String courseName;
    
    @Column(name = "subjectname")
    private String subjectName;
    
    @Column(name = "course_header")
    private String courseHeader;
    
    @Column(name = "notes")
    private String notes;
    
    @Column(name = "assingment")
    private String assignment;
    
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getCourseName() {
        return courseName;
    }
    
    public void setCourseName(String courseName) {
        this.courseName = courseName;
    }
    
    public String getSubjectName() {
        return subjectName;
    }
    
    public void setSubjectName(String subjectName) {
        this.subjectName = subjectName;
    }
    
    public String getCourseHeader() {
        return courseHeader;
    }
    
    public void setCourseHeader(String courseHeader) {
        this.courseHeader = courseHeader;
    }
    
    public String getNotes() {
        return notes;
    }
    
    public void setNotes(String notes) {
        this.notes = notes;
    }
    
    public String getAssignment() {
        return assignment;
    }
    
    public void setAssignment(String assignment) {
        this.assignment = assignment;
    }
}

