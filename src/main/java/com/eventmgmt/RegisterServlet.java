package com.eventmgmt;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String eventIdStr = req.getParameter("eventId");

        if (name == null || name.trim().isEmpty() || email == null || email.trim().isEmpty() || eventIdStr == null) {
            req.setAttribute("error", "All fields are required.");
            RequestDispatcher dispatcher = req.getRequestDispatcher("/register.jsp");
            dispatcher.forward(req, resp);
            return;
        }

        int eventId;
        try {
            eventId = Integer.parseInt(eventIdStr);
        } catch (NumberFormatException ex) {
            req.setAttribute("error", "Invalid event selected."); 
            RequestDispatcher dispatcher = req.getRequestDispatcher("/register.jsp");
            dispatcher.forward(req, resp);
            return;
        }

        synchronized (getServletContext()) {
            List<Event> events = (List<Event>) getServletContext().getAttribute("events"); 
            if (events != null) {
                for (Event e : events) {
                    if (e.getId() == eventId) {
                        e.register();
                        req.setAttribute("message", "Thanks " + name + ", you are registered for '" + e.getName() + "'.");
                        RequestDispatcher dispatcher = req.getRequestDispatcher("/register.jsp");
                        dispatcher.forward(req, resp);
                        return;
                    }
                }
            }
        }

        req.setAttribute("error", "Selected event not found."); 
        RequestDispatcher dispatcher = req.getRequestDispatcher("/register.jsp");
        dispatcher.forward(req, resp);
    }
}
