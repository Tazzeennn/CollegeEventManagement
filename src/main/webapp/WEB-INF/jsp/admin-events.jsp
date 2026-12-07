<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Events | CampusConnect</title>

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

        .heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            gap: 15px;
        }

        h1 {
            margin: 0;
        }

        .add-button {
            background: #e8ad62;
            color: #14243d;
            padding: 12px 18px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }

        .table-box {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #e8e8e8;
        }

        th {
            background: #f0f2f5;
        }

        .edit {
            color: #174ea6;
            text-decoration: none;
            margin-right: 12px;
            font-weight: bold;
        }

        .delete {
            color: #c0392b;
            text-decoration: none;
            font-weight: bold;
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
        }
    </style>
</head>

<body>

<nav>CampusConnect.</nav>

<div class="container">

    <div class="heading">
        <h1>Manage Events</h1>
        <a class="add-button" href="/admin/events/new">+ Add New Event</a>
    </div>

    <div class="table-box">

        <table>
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
                        <a class="edit"
                           href="/admin/events/edit/${event.id}">Edit</a>

                        <a class="delete"
                           href="/admin/events/delete/${event.id}"
                           onclick="return confirm('Delete this event?')">
                            Delete
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </table>

        <c:if test="${empty events}">
            <p class="empty">No events available.</p>
        </c:if>

    </div>

    <a class="back-link" href="/">← Back to Home</a>

</div>

</body>
</html>