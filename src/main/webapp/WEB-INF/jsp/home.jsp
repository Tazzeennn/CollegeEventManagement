<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>CampusConnect | College Events</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f6f5f1;
            color: #17243a;
        }

        /* Navigation */
        nav {
            background: #14243d;
            padding: 20px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .logo {
            color: white;
            font-size: 23px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        nav a {
            color: #e5e9f0;
            text-decoration: none;
            margin-left: 25px;
            font-size: 14px;
        }

        nav a:hover {
            color: #e8ad62;
        }

        /* Hero section */
        .hero {
            background: #14243d;
            color: white;
            padding: 85px 8%;
            text-align: left;
        }

        .hero span {
            color: #e8ad62;
            font-size: 13px;
            letter-spacing: 3px;
            text-transform: uppercase;
        }

        .hero h1 {
            font-size: 46px;
            margin: 18px 0;
            max-width: 650px;
            line-height: 1.2;
        }

        .hero p {
            color: #cbd3df;
            font-size: 16px;
            line-height: 1.8;
            max-width: 550px;
        }

        .hero-button {
            display: inline-block;
            margin-top: 28px;
            padding: 14px 25px;
            background: #e8ad62;
            color: #14243d;
            text-decoration: none;
            font-weight: bold;
            border-radius: 5px;
        }

        .hero-button:hover {
            background: #f4c98f;
        }

        /* Events section */
        .events-section {
            padding: 65px 8%;
        }

        .section-label {
            color: #b47a35;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-size: 12px;
            font-weight: bold;
        }

        .section-heading {
            font-size: 32px;
            margin: 12px 0 35px;
        }

        .event-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 340px));
            justify-content: center;
            gap: 25px;
            max-width: 1100px;
            margin: 0 auto;
        }

        .event {
            background: white;
            padding: 28px;
            border-radius: 10px;
            border: 1px solid #e9e6df;
            box-shadow: 0 5px 20px rgba(20, 36, 61, 0.06);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .event:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 28px rgba(20, 36, 61, 0.12);
        }

        .event-tag {
            display: inline-block;
            background: #f8eddd;
            color: #986326;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 11px;
            margin-bottom: 18px;
            font-weight: bold;
        }

        .event h3 {
            font-size: 21px;
            margin-bottom: 12px;
            color: #17243a;
        }

        .event p {
            color: #687386;
            line-height: 1.7;
            font-size: 14px;
            margin-bottom: 10px;
        }

        .register-button {
            display: inline-block;
            margin-top: 15px;
            background: #14243d;
            color: white;
            padding: 12px 18px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 13px;
            font-weight: bold;
        }

        .register-button:hover {
            background: #294568;
        }

        .empty-message {
            background: white;
            padding: 30px;
            border-radius: 8px;
            color: #687386;
        }

        /* Footer */
        footer {
            background: #14243d;
            color: #cbd3df;
            text-align: center;
            padding: 25px;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            nav {
                padding: 18px 5%;
            }

            nav a {
                margin-left: 0;
                margin-right: 15px;
            }

            .hero {
                padding: 60px 6%;
            }

            .hero h1 {
                font-size: 34px;
            }

            .events-section {
                padding: 45px 6%;
            }
        }
    </style>
</head>

<body>

<nav>
    <div class="logo">CampusConnect.</div>

    <div>
        <a href="/">Home</a>
        <a href="#events">Events</a>
        <a href="/admin/events">Admin</a>
    </div>
</nav>

<section class="hero">
    <span>Discover · Participate · Connect</span>

    <h1>Where Campus Life Comes Alive.</h1>

    <p>
        Discover exciting college events, meet new people,
        explore your interests and make unforgettable memories.
        Your next campus experience starts here.
    </p>

    <a href="#events" class="hero-button">Explore Events &rarr;</a>
</section>

<section class="events-section" id="events">

    <div class="section-label">What's happening</div>

    <h2 class="section-heading">Upcoming Events</h2>

    <c:if test="${not empty events}">
        <div class="event-grid">

            <c:forEach var="event" items="${events}">
                <div class="event">

                    <div class="event-tag">CAMPUS EVENT</div>

                    <h3>${event.title}</h3>

                    <p>${event.description}</p>

                    <p><strong>Date:</strong> ${event.eventDate}</p>

                    <p><strong>Location:</strong> ${event.location}</p>

                    <a href="/register/${event.id}" class="register-button">
                        Register Now &rarr;
                    </a>

                </div>
            </c:forEach>

        </div>
    </c:if>

    <c:if test="${empty events}">
        <div class="empty-message">
            No events available right now. Please check again soon.
        </div>
    </c:if>

</section>

<footer>
    &copy; 2026 CampusConnect. College Event Management System.
</footer>

</body>
</html>