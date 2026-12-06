package com.college.eventmanagement.service;

import com.college.eventmanagement.model.Event;
import com.college.eventmanagement.model.Registration;
import com.college.eventmanagement.repository.EventRepository;
import com.college.eventmanagement.repository.RegistrationRepository;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;

@Service
public class RegistrationService {

    private final RegistrationRepository registrationRepository;
    private final EventRepository eventRepository;

    public RegistrationService(
            RegistrationRepository registrationRepository,
            EventRepository eventRepository) {
        this.registrationRepository = registrationRepository;
        this.eventRepository = eventRepository;
    }

    public Registration registerStudent(
            String studentName, String studentEmail, Long eventId) {

        Event event = eventRepository.findById(eventId)
                .orElseThrow(() -> new RuntimeException("Event not found"));

        Registration registration = new Registration();
        registration.setStudentName(studentName);
        registration.setStudentEmail(studentEmail);
        registration.setRegistrationDate(LocalDate.now());
        registration.setEvent(event);

        return registrationRepository.save(registration);
    }
    public List<Registration> getAllStudentRegistrations() {
        return registrationRepository.findAll();
    }
}
