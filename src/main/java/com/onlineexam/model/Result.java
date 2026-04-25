
package com.onlineexam.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name= "results")
public class Result {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    private Integer score;
    
    @Column(name = "total_marks")
    private Integer totalMarks;
    
    @Column(name = "obtained_marks")
    private Integer obtainedMarks;
    
    @Column(name = "percentage")
    private Double percentage;
    
    @Column(name = "status")
    private String status;
    
    @Column(name = "submitted_at", insertable=false, updatable=false)
    private LocalDateTime submittedAt;
    @Column(name = "exam_date")
    private LocalDateTime examDate;
    @ManyToOne
    @JoinColumn(name="user_id", nullable=false)
    private User user;
    @ManyToOne
    @JoinColumn(name="exam_id", nullable=false)
    private Exam exam;
    
    public int getId(){
        return id;
    }
    public void setId(int id){
        this.id = id;
    }
    public Integer getScore(){
        return score;
    }
    public void setScore(Integer score){
        this.score = score;
    }
    
    public Integer getTotalMarks(){
        return totalMarks;
    }
    public void setTotalMarks(Integer totalMarks){
        this.totalMarks = totalMarks;
    }
    
    public Integer getObtainedMarks(){
        return obtainedMarks;
    }
    public void setObtainedMarks(Integer obtainedMarks){
        this.obtainedMarks = obtainedMarks;
    }
    
    public Double getPercentage(){
        return percentage;
    }
    public void setPercentage(Double percentage){
        this.percentage = percentage;
    }
    
    public String getStatus(){
        return status;
    }
    public void setStatus(String status){
        this.status = status;
    }
    
    public LocalDateTime getSubmittedAt(){
        return submittedAt;
    }
    public void setSubmittedAt(LocalDateTime submittedAt){
        this.submittedAt = submittedAt;
    }
    public LocalDateTime getExamDate(){
        return examDate;
    }
    public void setExamDate(LocalDateTime examDate){
        this.examDate = examDate;
    }
    public User getUser(){
        return user;
    }
    public void setUser(User user){
        this.user = user;
    }
    public Exam getExam(){
        return exam;
    }
    public void setExam(Exam exam){
        this.exam = exam;
    }
    
}
