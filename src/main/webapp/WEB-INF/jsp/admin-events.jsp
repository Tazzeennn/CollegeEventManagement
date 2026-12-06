<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin - Manage Events</title>
</head>
<body>

<h1>Manage College Events</h1>

<a href="/admin/events/new">Add New Event</a>

<br><br>

<table border="1" cellpadding="10">
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Date</th>
        <th>Location</th>
        <th>Actions</th>
    </tr>

    <c:forEach var="event" items="${events}">
        <tr>
            <td>${event.id}</td>
            <td>${event.title}</td>
            <td>${event.eventDate}</td>
            <td>${event.location}</td>
            <td>
                <a href="/admin/events/delete/${event.id}"
                   onclick="return confirm('Delete this event?')">
                    Delete
                </a>
                <a href="/admin/events/edit/${event.id}">Edit</a>
            </td>
        </tr>
    </c:forEach>
</table>

<c:if test="${empty events}">
    <p>No events available.</p>
</c:if>

<br>
<a href="/">Back to Home</a>

</body>
</html>