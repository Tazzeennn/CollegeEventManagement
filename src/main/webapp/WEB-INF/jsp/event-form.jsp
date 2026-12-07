<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Event Form | CampusConnect</title>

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
            max-width: 650px;
            margin: 55px auto;
            padding: 0 20px;
        }

        .form-card {
            background: white;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.07);
        }

        h1 {
            margin-top: 0;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #7b8794;
            margin-bottom: 30px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }

        input, textarea {
            width: 100%;
            padding: 13px;
            margin-bottom: 22px;
            border: 1px solid #d5dce5;
            border-radius: 6px;
            font-size: 15px;
            font-family: Arial, sans-serif;
        }

        textarea {
            min-height: 110px;
            resize: vertical;
        }

        input:focus, textarea:focus {
            outline: none;
            border-color: #e8ad62;
        }

        button {
            width: 100%;
            padding: 14px;
            background: #14243d;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #263d5e;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 22px;
            color: #174ea6;
            text-decoration: none;
        }
    </style>
</head>

<body>

<nav>CampusConnect.</nav>

<div class="container">

    <div class="form-card">

        <h1>${empty event.id ? 'Add New Event' : 'Edit Event'}</h1>

        <p class="subtitle">
            Enter the details below to manage your college event.
        </p>

        <form action="/admin/events/save" method="post">

            <input type="hidden" name="id" value="${event.id}">

            <label>Event Title</label>
            <input type="text" name="title"
                   value="${event.title}"
                   placeholder="Enter event title" required>

            <label>Description</label>
            <textarea name="description"
                      placeholder="Describe your event"
                      required>${event.description}</textarea>

            <label>Event Date</label>
            <input type="date" name="eventDate"
                   value="${event.eventDate}" required>

            <label>Location</label>
            <input type="text" name="location"
                   value="${event.location}"
                   placeholder="Enter event location" required>

            <button type="submit">Save Event →</button>

        </form>

        <a class="back-link" href="/admin/events">
            ← Back to Manage Events
        </a>

    </div>

</div>

</body>
</html>