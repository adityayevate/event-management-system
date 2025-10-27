<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
  <title>Create Event</title>
</head>
<body>
  <%@ include file="header.jsp" %>
  <div class="card p-4">
    <h2>Create Event</h2>
    <form action="createEvent" method="post" class="mt-3">
      <div class="mb-3">
        <label class="form-label">Event Name</label>
        <input class="form-control" type="text" name="eventName" required>
      </div>
      <div class="mb-3">
        <label class="form-label">Date</label>
        <input class="form-control" type="date" name="eventDate">
      </div>
      <div class="mb-3">
        <label class="form-label">Location</label>
        <input class="form-control" type="text" name="eventLocation">
      </div>
      <button class="btn btn-success">Create</button>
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
