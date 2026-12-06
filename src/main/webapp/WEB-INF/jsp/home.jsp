<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>College Event Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f4f8;
            text-align: center;
            padding: 40px;
        }

        h1 {
            color: #243b55;
        }

        .event {
            background: white;
            padding: 20px;
            margin: 15px auto;
            max-width: 500px;
            border-radius: 8px;
        }
    </style>
</head>
<body>

<h1>College Event Management System</h1>
<p>Explore upcoming college events!</p>

<h2>Available Events</h2>

<c:forEach var="event" items="${events}">
    <div class="event">
        <h3>${event.title}</h3>
        <p>${event.description}</p>
        <p>Date: ${event.eventDate}</p>
        <p>Location: ${event.location}</p>
        <a href="/register/${event.id}">Register for this event</a>
    </div>
</c:forEach>

<c:if test="${empty events}">
    <p>No events available yet.</p>
</c:if>

</body>
</html>