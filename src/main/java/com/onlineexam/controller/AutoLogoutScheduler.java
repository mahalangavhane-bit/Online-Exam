
package com.onlineexam.controller;

import com.onlineexam.model.UserActivity;
import com.onlineexam.repository.UserActivityRepository;
import java.time.LocalDateTime;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
public class AutoLogoutScheduler {
    @Autowired
    private UserActivityRepository activityRepo;
    
    @Scheduled(fixedRate = 600000)
    public void autoLogoutAfter24Hours(){
        LocalDateTime cutoff = LocalDateTime.now().minusHours(24);
        
        List<UserActivity> activeSessions = activityRepo.findByLogoutTimeIsNullAndLoginTimeBefore(cutoff);
        for(UserActivity activity : activeSessions){
            activity.setLogoutTime(LocalDateTime.now());
            activity.setLogoutType("AUTO_LOGOUT");
            activityRepo.saveAndFlush(activity);
        }
    }
}
