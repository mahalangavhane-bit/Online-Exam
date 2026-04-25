package com.onlineexam.model;

import jakarta.persistence.*;


@Entity
@Table(name="questions")
public class Question {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    @Column(name = "question_text")
    private String questionText;
    
    @Column(name = "option_a")
    private String optionA;
    @Column(name = "option_b")
    private String optionB;
    @Column(name = "option_c")
    private String optionC;
    @Column(name = "option_d")
    private String optionD;
    @Column(name = "correct_answer")
    private String correctAnswer;
    private String subject;
   
    @ManyToOne
    @JoinColumn(name="exam_id")
    private Exam exam;
    public int getId(){
        return id;
    }
    public void setId(int id){
        this.id = id;
    }
    public String getQuestionText(){
        return questionText;
    }
    public void setQuestionText(String questionText){
        this.questionText = questionText;
    }
    public String getOptionA(){
        return optionA;
    }
    public void setOptionA(String optionA){
        this.optionA = optionA;
    }
    public String getOptionB(){
        return optionB;
    }
    public void setOptionB(String optionB){
        this.optionB = optionB;
    }
    public String getOptionC(){
        return optionC;
    }
    public void setOptionC(String optionC){
        this.optionC = optionC;
    }
    public String getOptionD(){
        return optionD;
    }
    public void setOptionD(String optionD){
        this.optionD = optionD;
    }
    public String getCorrectAnswer(){
        return correctAnswer;
    }
    public void setCorrectAnswer(String correctAnswer){
        this.correctAnswer = correctAnswer;
    }
    public Exam getExam(){
        return exam;
    }
    public void setExam(Exam exam){
        this.exam = exam;
    }
    public String getSubject(){
        return subject;
    }
    public void setSubject(String subject){
        this.subject = subject;
    }
}
