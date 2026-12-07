package com.college.eventmanagement.servlet;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/event-info")
public class EventInfoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        response.setContentType("text/html;charset=UTF-8");

        response.getWriter().println(
                "<html><body>" +
                        "<h1>College Event Management System</h1>" +
                        "<p>This page is served by a Java Servlet.</p>" +
                        "</body></html>"
        );
    }
}