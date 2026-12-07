<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Registrations | CampusConnect</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f6f5f1;
            color: #14243d;
        }

        nav {
            background: #14243d;
            color: white;
            padding: 22px 8%;
            font-size: 22px;
            font-weight: bold;
        }

        .container {
            max-width: 1100px;
            margin: 55px auto;
            padding: 0 20px;
        }

        h1 {
            margin-bottom: 10px;
        }

        .subtitle {
            color: #7b8794;
            margin-bottom: 30px;
        }

        .table-box {
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.06);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 16px;
            text-align: left;
            border-bottom: 1px solid #e8e8e8;
        }

        th {
            background: #f0f2f5;
            color: #14243d;
        }

        tr:hover {
            background: #fafafa;
        }

        .empty {
            text-align: center;
            padding: 25px;
            color: #7b8794;
        }

        .back-link {
            display: inline-block;
            margin-top: 25px;
            color: #174ea6;
            text-decoration: none;
            font-weight: bold;
        }
    </style>
</head>

<body>

<nav>CampusConnect.</nav>

<div class="container">

    <h1>Student Registrations</h1>

    <p class="subtitle">
        View students registered for your college events.
    </p>

    <div class="table-box">

        <table>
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
            <p class="empty">No registrations found.</p>
        </c:if>

    </div>

    <a class="back-link" href="/">← Back to Home</a>

</div>

</body>
</html>
