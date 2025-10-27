<%@ page contentType="text/html;charset=UTF-8" import="java.util.List, com.eventmgmt.Event" %>
<html>
<head><title>Register</title></head>
<body>
  <%@ include file="header.jsp" %>
  <div class="card p-4">
    <h2>Register for Event</h2>
    <%
      String paramId = request.getParameter("eventId");
      Integer eventId = null;
      if (paramId != null) {
        try { eventId = Integer.parseInt(paramId); } catch (Exception ignored) {}
      }
      List<Event> events = (List<Event>) application.getAttribute("events");
    %>
    <form action="registerEvent" method="post" class="mt-3">
      <div class="mb-3">
        <label class="form-label">Your Name</label>
        <input class="form-control" type="text" name="name" required>
      </div>
      <div class="mb-3">
        <label class="form-label">Email</label>
        <input class="form-control" type="email" name="email" required>
      </div>
      <div class="mb-3">
        <label class="form-label">Select Event</label>
        <select class="form-select" name="eventId" required>
          <option value="">-- Select --</option>
          <% if (events != null) { for (Event e : events) { %>
            <option value="<%= e.getId() %>" <%= (eventId!=null && eventId==e.getId())?"selected":"" %>><%= e.getName() %> (<%= e.getDate() %>)</option>
          <% } } %>
        </select>
      </div>
      <button class="btn btn-primary">Register</button>
    </form>
    <c:if test="${not empty message}">
      <div class="alert alert-success mt-3">${message}</div>
    </c:if>
    <c:if test="${not empty error}">
      <div class="alert alert-danger mt-3">${error}</div>
    </c:if>
  </div>
  <%@ include file="footer.jsp" %>
</body>
</html>
