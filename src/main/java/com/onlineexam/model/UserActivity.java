
package com.onlineexam.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import org.hibernate.annotations.DynamicUpdate;
import java.time.LocalDateTime;

@Entity
@Table(name = "user_activity")
@DynamicUpdate
public class UserActivity {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private int id;
  
  @ManyToOne
  @JoinColumn(name = "user_id", nullable = false)
  private User user;
  private LocalDateTime loginTime;
  
  @Column(nullable = true)
  private LocalDateTime logoutTime;
  
  @Column(name = "logout_type", nullable = true)
  private String logoutType;
  
  public int getId(){
      return id;
  }
  public void setId(int id){
      this.id = id;
  }
  public User getUser(){
      return user;
  }
  public void setUser(User user){
      this.user = user;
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
    public String getLogoutType(){
      return logoutType;
  }
     public void setLogoutType(String logoutType){
      this.logoutType = logoutType;
  }
  public String getUserName(){
      return user != null ? user.getName(): "";
  }
  public String getEmail(){
      return user != null ? user.getEmail() : "";
  }
  
}
