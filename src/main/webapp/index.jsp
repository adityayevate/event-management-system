<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
  <title>Event Management System</title>
</head>
<body>
  <%@ include file="header.jsp" %>
  <div class="card p-4">
    <h1 class="display-6">Welcome to the College Event Management System</h1>
    <p class="lead">Create, view and register for campus events. Professional, responsive and easy-to-use.</p>
    <div class="row mt-3">
      <div class="col-md-6">
        <div class="card p-3 mb-3">
          <h5>Create events</h5>
          <p>Create events with date and location.</p>
          <a class="btn btn-primary" href="create.jsp">Create Event</a>
        </div>
      </div>
      <div class="col-md-6">
        <div class="card p-3 mb-3">
          <h5>View events</h5>
          <p>Browse upcoming events and details.</p>
          <a class="btn btn-primary" href="viewEvents">View Events</a>
        </div>
      </div>
    </div>
  </div>
  <%@ include file="footer.jsp" %>
</body>
</html>
