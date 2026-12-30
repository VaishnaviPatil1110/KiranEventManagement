<%@ include file="../header.jsp" %>                   



<div class="container mt-5 text-center">
    <h1 class="text-center text-black">
 <marquee direction="right">Welcome, <%= session.getAttribute("username") %>!</marquee>
    </h1>
<br><br>
    <div class="row justify-content-center mt-4">
        <div class="col-md-3 mb-3">
            <div class="card p-3 bg-dark text-white">
                <a class="nav-link text-white" href="viewvenue.jsp">View Venue </a>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card p-3 bg-dark text-white">
                <a class="nav-link text-white" href="cater.jsp">View Caters </a>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card p-3 bg-dark text-white">
                <a class="nav-link text-white" href="fooditem.jsp">View Fooditems</a>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card p-3 bg-dark text-white">
                <a class="nav-link text-white" href="equipment.jsp"> View Equipments</a>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card p-3 bg-dark text-white">
                <a class="nav-link text-white" href="bookevent.jsp">Book an Event</a>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card p-3 bg-dark text-white">
                <a class="nav-link text-white" href="feedback.jsp">Feedback</a>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card p-3 bg-dark text-white">
                <a class="nav-link text-white" href="bookinghistory.jsp">Booking History</a>
            </div>
        </div>
        
        <div class="col-md-3 mb-3">
            <div class="card p-3 bg-dark text-white">
                <a class="nav-link text-white" href="custchangepass.jsp">Change Password</a>
            </div>
        </div>
        </div>
</div>
<%@ include file="../footer.jsp" %>