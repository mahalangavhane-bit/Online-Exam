
package com.onlineexam.repository;

import com.onlineexam.model.User;
import com.onlineexam.model.UserActivity;
import java.time.LocalDateTime;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;


public interface UserActivityRepository extends JpaRepository<UserActivity, Integer> {
    List<UserActivity> findByUserOrderByLoginTimeDesc(User user);
    List<UserActivity> findByLogoutTimeIsNullAndLoginTimeBefore(LocalDateTime time);
    
    // Find records with logout_time but no logout_type (null or empty)
    @Query("SELECT ua FROM UserActivity ua WHERE ua.logoutTime IS NOT NULL AND (ua.logoutType IS NULL OR ua.logoutType = '')")
    List<UserActivity> findByLogoutTimeNotNullAndLogoutTypeNull();
    
    // Find ALL records with logout_time (for comprehensive update)
    @Query("SELECT ua FROM UserActivity ua WHERE ua.logoutTime IS NOT NULL")
    List<UserActivity> findAllWithLogoutTime();
}
