
package com.onlineexam.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {
    @GetMapping("/")
    public String home(HttpSession session, Model model){
        com.onlineexam.model.User user = (com.onlineexam.model.User) session.getAttribute("user");
        if(user != null){
            if("ADMIN".equals(user.getRole())){
                return "redirect:/admin/dashboard";
            }else{
                return "redirect:/student/dashboard";
            }
        }
        return "home";
    } 
    
}



