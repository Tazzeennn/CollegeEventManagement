package com.college.eventmanagement.service;

import com.college.eventmanagement.model.Event;
import com.college.eventmanagement.repository.EventRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class EventService {

    private final EventRepository eventRepository;

    public EventService(EventRepository eventRepository) {
        this.eventRepository = eventRepository;
    }

    public List<Event> getAllEvents() {
        return eventRepository.findAll();
    }

    public Event saveEvent(Event event) {
        if (event.getId() != null) {
            Event existingEvent = eventRepository.findById(event.getId())
                    .orElseThrow();

            existingEvent.setTitle(event.getTitle());
            existingEvent.setDescription(event.getDescription());
            existingEvent.setEventDate(event.getEventDate());
            existingEvent.setLocation(event.getLocation());

            return eventRepository.save(existingEvent);
        }

        return eventRepository.save(event);
    }

    public void deleteEvent(Long id) {
        eventRepository.deleteById(id);
    }
}