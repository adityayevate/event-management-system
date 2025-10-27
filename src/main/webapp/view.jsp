<%@ page contentType="text/html;charset=UTF-8" import="java.util.List, com.eventmgmt.Event" %>
<html>
<head><title>View Events</title></head>
<body>
  <%@ include file="header.jsp" %>
  <div class="card p-4">
    <h2>Upcoming Events</h2>
    <%
      List<Event> events = (List<Event>) application.getAttribute("events"); 
      if (events == null || events.isEmpty()) {
    %>
        <div class="alert alert-info mt-3">No events found. Create one!</div>
    <%
      } else {
    %>
        <div class="list-group mt-3">
        <% for (Event e : events) { %>
          <div class="list-group-item d-flex justify-content-between align-items-center">
            <div>
              <h5 class="mb-1"><%= e.getName() %></h5>
              <small><%= e.getDate() %> • <%= e.getLocation() %></small>
            </div>
            <div class="text-end">
              <small class="d-block"><strong><%= e.getAttendees() %></strong> registered</small>
              <a class="btn btn-outline-primary btn-sm mt-2" href="register.jsp?eventId=<%= e.getId() %>">Register</a>
            </div>
          </div>
        <% } %>
        </div>
    <%
      }
    %>
  </div>
  <%@ include file="footer.jsp" %>
</body>
</html>
