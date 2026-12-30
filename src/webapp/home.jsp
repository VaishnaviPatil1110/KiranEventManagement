<%@ include file="../header.jsp" %>


<!-- Hero Section -->
<section class="hero">
<br><br>
    <div class="text-center">
    <h1><marquee direction="right">Welcome to the Kiran Event Management</marquee></h1>
        <p>Your one-stop solution for seamless event planning!</p>
        <a href="events.jsp" class="btn btn-primary">Explore Events</a>
    </div>
</section>

<!-- Upcoming Events Section -->
<section class="events">
    <div class="container">
        <h2 class="text-center my-4">Events</h2>
        <div class="row">
            <!-- Event 1 -->
            <div class="col-md-4">
                <div class="card bg-dark">
                    <img src="/KiranEventManagement/images/event22.jpeg"width="100%" height="170"  class="card-img-top" alt="Event 1">
                    <div class="card-body">
                        <h5 class="card-title text-white">Weeding</h5>
                    </div>
                </div>
            </div>
            <!-- Event 2 -->
            <div class="col-md-4">
                <div class="card bg-dark">
                    <img src="/KiranEventManagement/images/event23.jpeg "width="100%" height="170"  class="card-img-top" alt="Event 2">
                    <div class="card-body">
                        <h5 class="card-title text-white">Baby Shower</h5>
                    </div>
                </div>
            </div>
            <!-- Event 3 -->
            <div class="col-md-4">
                <div class="card bg-dark">
                    <img src="/KiranEventManagement/images/event25.jpeg"width="100%" height="170"  class="card-img-top" alt="Event 3">
                    <div class="card-body text-white">
                        <h5 class="card-title">Naming Ceremoney</h5>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="../footer.jsp" %>
