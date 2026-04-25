
package com.onlineexam.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name="exams")
public class Exam {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    @Column(name = "exam_name")
    private String examName;
    private String subject;
    // DB column can contain NULL. Using Integer prevents Hibernate crash when NULL is read.
    private Integer duration;
    @Column(name = "subject_id")
    private Integer subjectId;
    
    @Column(name = "total_questions")
    private int totalQuestions = 0;
    
    @Column(name = "duration_minutes")
    // DB column can contain NULL. Using Integer prevents Hibernate crash when NULL is read.
    private Integer durationMinutes = 0;
    
    @Column(name = "created_at", insertable = false, updatable = false)
    private LocalDateTime createdAt;
    
    @OneToMany(mappedBy = "exam",cascade= CascadeType.ALL)
    private List<Question> questions;
    
    @OneToMany(mappedBy = "exam",cascade = CascadeType.ALL)
    private List<Result> results;
    
    public int getId(){
        return id;
    }
    public void setId(int id){
        this.id = id;
    }
    public String getExamName(){
        return examName;
    }
    public void setExamName(String examName){
        this.examName = examName;
    }
    public String getSubject(){
        return subject;
    }
    public void setSubject(String subject){
        this.subject = subject;
    }
    public Integer getDuration(){
        return duration;
    }
    public void setDuration(Integer duration){
        this.duration = duration;
    }
    public int getTotalQuestions(){
        return totalQuestions;
    }
    public void setTotalQuestions(int totalQuestions){
        this.totalQuestions = totalQuestions;
    }
    public Integer getDurationMinutes(){
        return durationMinutes;
    }
    public void setDurationMinutes(Integer durationMinutes){
        this.durationMinutes = durationMinutes;
    }
    
    public LocalDateTime getCreatedAt(){
        return createdAt;
    }

    public void setSubjectId(Integer subjectId) {
        this.subjectId = subjectId;
    }
    
}
