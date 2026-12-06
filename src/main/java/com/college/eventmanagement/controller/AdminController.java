package com.college.eventmanagement.controller;

import com.college.eventmanagement.service.RegistrationService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AdminController {

    private final RegistrationService registrationService;

    public AdminController(RegistrationService registrationService) {
        this.registrationService = registrationService;
    }

    @GetMapping("/admin/registrations")
    public String viewRegistrations(Model model) {
        model.addAttribute("registrations",
                registrationService.getAllStudentRegistrations());
        return "admin-registration";
    }
}