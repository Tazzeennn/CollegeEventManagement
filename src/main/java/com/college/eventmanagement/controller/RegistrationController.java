package com.college.eventmanagement.controller;

import com.college.eventmanagement.service.EventService;
import com.college.eventmanagement.service.RegistrationService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class RegistrationController {

    private final EventService eventService;
    private final RegistrationService registrationService;

    public RegistrationController(
            EventService eventService,
            RegistrationService registrationService) {
        this.eventService = eventService;
        this.registrationService = registrationService;
    }

    @GetMapping("/register/{id}")
    public String showRegistration(@PathVariable Long id, Model model) {
        model.addAttribute("event", eventService.getAllEvents()
                .stream()
                .filter(e -> e.getId().equals(id))
                .findFirst()
                .orElseThrow());
        return "register";
    }

    @PostMapping("/register")
    public String registerStudent(
            @RequestParam String studentName,
            @RequestParam String studentEmail,
            @RequestParam Long eventId) {

        registrationService.registerStudent(studentName, studentEmail, eventId);
        return "redirect:/";
    }
}