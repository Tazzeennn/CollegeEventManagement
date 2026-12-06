package com.college.eventmanagement.controller;

import com.college.eventmanagement.model.Event;
import com.college.eventmanagement.service.EventService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class EventController {

    private final EventService eventService;

    public EventController(EventService eventService) {
        this.eventService = eventService;
    }

    @GetMapping("/admin/events")
    public String viewEvents(Model model) {
        model.addAttribute("events", eventService.getAllEvents());
        return "admin-events";
    }

    @GetMapping("/admin/events/new")
    public String showAddEventForm(Model model) {
        model.addAttribute("event", new Event());
        return "event-form";
    }
    @GetMapping("/admin/events/edit/{id}")
    public String showEditEventForm(@PathVariable Long id, Model model) {

        Event event = eventService.getAllEvents().stream()
                .filter(e -> e.getId().equals(id))
                .findFirst()
                .orElseThrow();

        model.addAttribute("event", event);
        return "event-form";
    }

    @PostMapping("/admin/events/save")
    public String saveEvent(@ModelAttribute Event event) {
        eventService.saveEvent(event);
        return "redirect:/admin/events";
    }

    @GetMapping("/admin/events/delete/{id}")
    public String deleteEvent(@PathVariable Long id) {
        eventService.deleteEvent(id);
        return "redirect:/admin/events";
    }
}