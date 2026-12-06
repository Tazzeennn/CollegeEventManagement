<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin - Student Registrations</title>
</head>
<body>

<h1>Student Registrations</h1>

<table border="1" cellpadding="10">
    <tr>
        <th>ID</th>
        <th>Student Name</th>
        <th>Email</th>
        <th>Event</th>
        <th>Registration Date</th>
    </tr>

    <c:forEach var="registration" items="${registrations}">
        <tr>
            <td>${registration.id}</td>
            <td>${registration.studentName}</td>
            <td>${registration.studentEmail}</td>
            <td>${registration.event.title}</td>
            <td>${registration.registrationDate}</td>
        </tr>
    </c:forEach>
</table>

<c:if test="${empty registrations}">
    <p>No registrations found.</p>
</c:if>

<br>
<a href="/">Back to Home</a>

</body>
</html>