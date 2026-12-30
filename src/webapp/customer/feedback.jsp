<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@ include file="../header.jsp" %>
<%

if (request.getParameter("btnsubmit") != null) {
    String name = request.getParameter("name");
    String rating = request.getParameter("rating");
    String email = request.getParameter("email");
    String comments = request.getParameter("feedback");
    Date dt = new Date();
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    String fdate = sdf.format(dt);
    db.executeSql("insert into feedback(CustomerName, Email, Rating, Comments, Date) values(?,?,?,?,?)", name, email, rating, comments, fdate);
    msg = "Feedback Record Successfully";
}
%>

<div class="container mt-5 col-7">
<div class="card" style="background: url('/KiranEventManagement/images/bg1.jpeg') no-repeat center/cover; 
                             padding: 20px; 
                             border-radius: 10px; 
                             box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); 
                             border: 2px solid black;">
    
    <div class="card-head">
        <h2>Feedback Form</h2>
        </div><div class="card-body">
        <form action="" method="post"><br>
            <div class="form-group">
                <label for="name">Your Name</label>
                <input type="text" id="name" name="name" placeholder="Enter your name" class="form-control"style="border: 2px solid black;" required/>
            </div><br>

            <div class="form-group">
                <label for="email">Your Email</label>
                <input type="email" id="email" name="email" placeholder="Enter your email" class="form-control"style="border: 2px solid black;" required/>
            </div><br>

            <div class="form-group" class="form-control" >
                <label for="rating">Rate our Service</label>
                <select id="rating" name="rating" style="border: 2px solid black;"required>
                    <option value="">Select Rating</option>
                    <option value="1">1 - Very Poor</option>
                    <option value="2">2 - Poor</option>
                    <option value="3">3 - Average</option>
                    <option value="4">4 - Good</option>
                    <option value="5">5 - Excellent</option>
                </select>
            </div><br>

            <div class="form-group" class="form-control">
                <label for="comments">Your Comments</label>
                <textarea class="form-control" name="feedback" rows="10"style="border: 2px solid black;"></textarea>
            </div><br>

            <div class="form-group">
                <button type="submit" name="btnsubmit" class="btn btn-success">Submit Feedback</button>
            </div>
        </form>
</div>
        </div>
</div>

<%@ include file="../footer.jsp" %>
