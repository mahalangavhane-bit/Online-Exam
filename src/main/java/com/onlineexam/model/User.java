package com.onlineexam.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name="users")
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    
    private String name;
    @Column(unique = true)
    private String email;
    private String password;
    private String role;
    
    @ManyToOne
    @JoinColumn(name = "selected_exam_id")
    private Exam selectedExam;
    
    @Column(name = "exam_scheduled_date_time")
    private LocalDateTime examScheduledDateTime;
    
    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL)
    private List<Result> results;
    
    public int getId(){
        return id;
    }
    public void setId(int id){
        this.id = id;
    }
    public String getName(){
        return name;
    }
    public void setName(String name){
        this.name = name;
    }
    public String getEmail(){
        return email;
    }
    public void setEmail(String email){
        this.email = email;
    }
    public String getPassword(){
        return password;
    }
    public void setPassword(String password){
        this.password = password;
    }
    public String getRole(){
        return role;
    }
    public void setRole(String role){
        this.role = role;
    }
    
    public List<Result> getResults(){
        return results;
    }
    public void setResults(List<Result> results){
        this.results = results;
    }
    
    public Exam getSelectedExam(){
        return selectedExam;
    }
    
    public void setSelectedExam(Exam selectedExam){
        this.selectedExam = selectedExam;
    }
    
    public LocalDateTime getExamScheduledDateTime(){
        return examScheduledDateTime;
    }
    
    public void setExamScheduledDateTime(LocalDateTime examScheduledDateTime){
        this.examScheduledDateTime = examScheduledDateTime;
    }
}

