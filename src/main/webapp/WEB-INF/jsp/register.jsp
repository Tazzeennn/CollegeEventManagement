<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register for Event</title>
</head>
<body>

<h1>Register for ${event.title}</h1>

<form action="/register" method="post">

    <input type="hidden" name="eventId" value="${event.id}">

    <label>Student Name:</label>
    <input type="text" name="studentName" required>

    <br><br>

    <label>Student Email:</label>
    <input type="email" name="studentEmail" required>

    <br><br>

    <button type="submit">Register</button>

</form>

<a href="/">Back to Events</a>

</body>
</html>