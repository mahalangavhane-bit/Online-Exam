
package com.onlineexam.listener;

import com.onlineexam.model.UserActivity;
import com.onlineexam.repository.UserActivityRepository;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;
import java.time.LocalDateTime;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

@Component
public class SessionListener implements HttpSessionListener {
    @Autowired
    private UserActivityRepository activityRepo;
    
    @Override
    public void sessionCreated(HttpSessionEvent se) {
        // Not needed for our use case
    }
    
    @Override
    public void sessionDestroyed(HttpSessionEvent se){
        try {
            Object activityIdObj = se.getSession().getAttribute("activityId");
            if(activityIdObj != null){
                Integer activityId = (Integer) activityIdObj;
                UserActivity activity = activityRepo.findById(activityId).orElse(null);
                
                // Only set SYSTEM_LOGOUT if logoutTime is null AND logoutType is not already set
                // This prevents overwriting USER_LOGOUT when user manually logs out
                if(activity != null && activity.getLogoutTime() == null && activity.getLogoutType() == null){
                    activity.setLogoutTime(LocalDateTime.now());
                    activity.setLogoutType("SYSTEM_LOGOUT");
                    activityRepo.saveAndFlush(activity); // Ensure the save is committed
                }
            }
        } catch (Exception e) {
            // Log error but don't throw - session destruction should not fail
            System.err.println("Error in SessionListener: " + e.getMessage());
        }
    }
    
}
