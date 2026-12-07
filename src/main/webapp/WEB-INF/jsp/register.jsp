<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register | CampusConnect</title>
    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f5f7fb;
            color: #243b55;
        }

        nav {
            background: #174ea6;
            color: white;
            padding: 22px 8%;
            font-size: 22px;
            font-weight: bold;
        }

        .container {
            max-width: 520px;
            margin: 65px auto;
            padding: 35px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.08);
        }

        .subtitle { color: #7b8794; margin-bottom: 30px; }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 13px;
            margin-bottom: 22px;
            border: 1px solid #d5dce5;
            border-radius: 6px;
            font-size: 15px;
        }

        input:focus {
            outline: none;
            border-color: #174ea6;
        }

        button {
            width: 100%;
            padding: 14px;
            background: #174ea6;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover { background: #103b80; }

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
    <h1>Event Registration</h1>
    <p class="subtitle">Complete the details below to reserve your place.</p>

    <h3>${event.title}</h3>

    <form action="/register" method="post">
        <input type="hidden" name="eventId" value="${event.id}">

        <label>Student Name</label>
        <input type="text" name="studentName"
               placeholder="Enter your full name" required>

        <label>Student Email</label>
        <input type="email" name="studentEmail"
               placeholder="Enter your email address" required>

        <button type="submit">Confirm Registration →</button>
    </form>

    <a class="back-link" href="/">← Back to Events</a>
</div>

</body>
</html><%@ page contentType="text/html;charset=UTF-8" language="java" %>
       <!DOCTYPE html>
       <html>
       <head>
           <title>Register | CampusConnect</title>
           <style>
               * { box-sizing: border-box; }

               body {
                   margin: 0;
                   font-family: Arial, sans-serif;
                   background: #f5f7fb;
                   color: #243b55;
               }

               nav {
                   background: #174ea6;
                   color: white;
                   padding: 22px 8%;
                   font-size: 22px;
                   font-weight: bold;
               }

               .container {
                   max-width: 520px;
                   margin: 65px auto;
                   padding: 35px;
                   background: white;
                   border-radius: 12px;
                   box-shadow: 0 5px 25px rgba(0,0,0,0.08);
               }

               .subtitle { color: #7b8794; margin-bottom: 30px; }

               label {
                   display: block;
                   margin-bottom: 8px;
                   font-weight: bold;
               }

               input {
                   width: 100%;
                   padding: 13px;
                   margin-bottom: 22px;
                   border: 1px solid #d5dce5;
                   border-radius: 6px;
                   font-size: 15px;
               }

               input:focus {
                   outline: none;
                   border-color: #174ea6;
               }

               button {
                   width: 100%;
                   padding: 14px;
                   background: #174ea6;
                   color: white;
                   border: none;
                   border-radius: 6px;
                   font-size: 16px;
                   font-weight: bold;
                   cursor: pointer;
               }

               button:hover { background: #103b80; }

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
           <h1>Event Registration</h1>
           <p class="subtitle">Complete the details below to reserve your place.</p>

           <h3>${event.title}</h3>

           <form action="/register" method="post">
               <input type="hidden" name="eventId" value="${event.id}">

               <label>Student Name</label>
               <input type="text" name="studentName"
                      placeholder="Enter your full name" required>

               <label>Student Email</label>
               <input type="email" name="studentEmail"
                      placeholder="Enter your email address" required>

               <button type="submit">Confirm Registration →</button>
           </form>

           <a class="back-link" href="/">← Back to Events</a>
       </div>

       </body>
       </html>