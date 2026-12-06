<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add College Event</title>
</head>
<body>

<h1>Add New Event</h1>

<form action="/admin/events/save" method="post">
<input type="hidden" name="id" value="${event.id}">

    <label>Event Title:</label>
    <input type="text" name="title" value="${event.title}" required>

    <br><br>

    <label>Description:</label>
<textarea name="description" required>${event.description}</textarea>
    <br><br>

    <label>Event Date:</label>
    <input type="date" name="eventDate" value="${event.eventDate}" required>

    <br><br>

    <label>Location:</label>
    <input type="text" name="location" value="${event.location}" required>

    <br><br>

    <button type="submit">Save Event</button>

</form>

<br>
<a href="/admin/events">Back to Manage Events</a>

</body>
</html>