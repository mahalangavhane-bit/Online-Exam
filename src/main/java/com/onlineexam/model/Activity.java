
package com.onlineexam.model;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDateTime;

@Entity
@Table(name = "activities")
public class Activity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    private String userName;
    private String email;
    
    private LocalDateTime loginTime;
    private LocalDateTime logoutTime;
    
    public int getId(){
        return id;
    }
    public void setId(int id){
        this.id = id;
    }
    public String getUserName(){
        return userName;
    }
    public void setUserName(String userName){
        this.userName = userName;
    }
    
    public String getEmail(){
        return email;
    }
    public void setEmail(String email){
        this.email = email;
    }
    public LocalDateTime getLoginTime(){
        return loginTime;
    }
    public void setLoginTime(LocalDateTime loginTime){
        this.loginTime = loginTime;
    }
    public LocalDateTime getLogoutTime(){
        return logoutTime;
    }
    public void setLogoutTime(LocalDateTime logoutTime){
        this.logoutTime = logoutTime;
    }
    
}
