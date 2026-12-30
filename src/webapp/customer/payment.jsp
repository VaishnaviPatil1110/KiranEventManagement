<%@page import="java.sql.*"%>
<%@ include file="../header.jsp"%>

<%
String bookid = "";
String totalcost = "0"; // Default value
 msg = "";

// Fetch the latest booking record
ResultSet rs = db.getRows("SELECT BookId, TotalCost FROM book ORDER BY bookid DESC LIMIT 1");
if (rs.next()) {
    bookid = rs.getString("bookid");
    totalcost = rs.getString("totalcost");
}
rs.close();

// Handle payment submission
if (request.getMethod().equalsIgnoreCase("POST")) {
    String cardname = request.getParameter("cardname");
    String cardnumber = request.getParameter("cardnumber");
    String expiry = request.getParameter("expiry");
    String cvv = request.getParameter("cvv");

    // Save payment details (In real applications, use secure payment gateways)
    db.executeSql("INSERT INTO payment (bookid, totalcost, cardname, cardnumber, expiry, cvv, status) VALUES (?, ?, ?, ?, ?, ?, 'Paid')",
                  bookid, totalcost, cardname, cardnumber, expiry, cvv);
    
    msg = "Payment Successful!";
    response.sendRedirect("invoice.jsp?bookid=" + bookid);
}
%>

<div class="container mt-5 col-7">
<div class="card" style="background: url('/KiranEventManagement/images/bg1.jpeg') no-repeat center/cover; 
                             padding: 20px; 
                             border-radius: 10px; 
                             box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); 
                             border: 2px solid black;">
    
        <div class="card-header"><h4>Payment Form</h4></div>
        <div class="card-body">
            <form action="" method="POST">
                <div class="form-group">
                    <label>Booking ID</label>
                    <input type="text" name="bookid" value="<%= bookid %>" class="form-control" style="border: 2px solid black;"readonly/>
                </div>

                <div class="form-group">
                    <label>Total Amount</label>
                    <input type="text" name="totalcost" value="<%= totalcost %>" class="form-control" style="border: 2px solid black;"readonly/>
                </div>

                <div class="form-group">
                    <label>Cardholder Name</label>
                    <input type="text" name="cardname" class="form-control"style="border: 2px solid black;" required/>
                </div>

                <div class="form-group">
                    <label>Card Number</label>
                    <input type="text" name="cardnumber" class="form-control"style="border: 2px solid black;" required/>
                </div>

                <div class="form-group">
                    <label>Expiry Date</label>
                    <input type="date" name="expiry" class="form-control"style="border: 2px solid black;" required/>
                </div>

                <div class="form-group">
                    <label>CVV</label>
                    <input type="password" name="cvv" class="form-control" style="border: 2px solid black;"required/>
                </div>
<br>
                <div class="form-group">
                    <button type="submit" class="btn btn-success">Make Payment</button>
                </div>

                <p style="color: green;"><%= msg %></p>
            </form>
        </div>
    </div>
</div>

<%@ include file="../footer.jsp"%>
