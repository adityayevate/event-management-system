package com.eventmgmt;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class CreateEventServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String name = req.getParameter("eventName");
        String date = req.getParameter("eventDate");
        String location = req.getParameter("eventLocation");

        if (name == null || name.trim().isEmpty()) {
            req.setAttribute("error", "Event name is required.");
            RequestDispatcher dispatcher = req.getRequestDispatcher("/create.jsp");
            dispatcher.forward(req, resp);
            return;
        }

        synchronized (getServletContext()) {
            List<Event> events = (List<Event>) getServletContext().getAttribute("events"); 
            if (events == null) {
                events = new ArrayList<>();
            }
            int nextId = events.size() + 1;
            Event e = new Event(nextId, name.trim(), date == null ? "TBD" : date, location == null ? "TBD" : location.trim());
            events.add(e);
            getServletContext().setAttribute("events", events);
        }

        req.setAttribute("message", "Event created successfully.");
        RequestDispatcher dispatcher = req.getRequestDispatcher("/create.jsp");
        dispatcher.forward(req, resp);
    }
}
