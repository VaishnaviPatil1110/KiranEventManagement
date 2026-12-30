<%@page import="com.util.db.DataAccess"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    DataAccess db = new DataAccess();
    String msg = "";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Header</title>
    <link href="/KiranEventManagement/css/bootstrap.css" rel="stylesheet"/>
    <link href="/KiranEventManagement/css/DataTables/DataTables.css" rel="stylesheet">
</head>
<body style="background-image:url('/KiranEventManagement/images/bg1.jpg'); background-size: 100%">
<nav class="navbar navbar-expand-lg bg-dark" data-bs-theme="light">
  <div class="container-fluid">
    <a class="navbar-brand text-white" href="#">Kiran Event Management</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarColor03" aria-controls="navbarColor03" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarColor03">
      <ul class="navbar-nav me-auto">
       <%
       String username = (String) session.getAttribute("username");
       String userType = (String) session.getAttribute("type");

       if (username == null) {  
       %>
        <li class="nav-item"><a class="nav-link active text-white" href="home.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="aboutus.jsp">About Us</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="contactus.jsp">Contact Us</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="gallary.jsp">Gallery</a></li>
        <li class="nav-item"><a class="nav-link text-white btn-info" href="login.jsp">Log In</a></li>
        <li class="nav-item"><a class="nav-link text-white btn-danger" href="signup.jsp">Sign Up</a></li>
       <%} else if (userType != null && userType.equals("admin")) {  
       %>
       <li class="nav-item">
        <a class="nav-link text-white" href="#"><%= session.getAttribute("username") %></a>
        </li>
        <li class="nav-item"><a class="nav-link text-white" href="venuemanage.jsp">Venue Manage</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="addcaters.jsp">Caters Manage</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="foodmanage.jsp">Food Manage</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="eqipmentmanage.jsp">Equipment Manage</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="bookinglist.jsp">Booking List</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="reportlist.jsp">Report</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="adminchangepass.jsp">Change Password</a></li>
        <li class="nav-item"><a class="nav-link text-white btn-danger" href="logout.jsp">Logout</a></li>
       <%} else {  
       %>
       <li class="nav-item">
                            <a class="nav-link text-white" href="#"><%= session.getAttribute("username") %></a>
                        </li>
                        
        <li class="nav-item"><a class="nav-link text-white" href="viewvenue.jsp"> Venue</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="cater.jsp"> Cateres</a></li>
        
        <li class="nav-item"><a class="nav-link text-white" href="fooditem.jsp">Fooditems</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="equipment.jsp"> Equipment</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="bookevent.jsp">Book Event</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="bookinghistory.jsp">Booking History</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="feedback.jsp">Feedback</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="custchangepass.jsp">Change Password</a></li>
        <li class="nav-item"><a class="nav-link text-white bg-danger" href="/KiranEventManagement/admin/logout.jsp">Logout</a></li>
       <%} %>
      </ul>
       </div>
  </div>
</nav>

<!-- Include Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
