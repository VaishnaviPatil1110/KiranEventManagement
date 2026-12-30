<%@page import="java.sql.*"%>
<%@ include file="../header.jsp"%>

<%
String bookid = request.getParameter("bookid");
String eventdate = "", eventtype = "", venuename = "", venuecost = "", guest = "", fooditems = "", foodcost = "", eqitems = "", eqcost = "", totalcost = "";
double taxRate = 0.05; // 5% tax
double taxAmount = 0.0;
double grandTotal = 0.0;

// Fetch booking details
ResultSet rs = db.getRows("SELECT * FROM book WHERE bookid = '" + bookid + "'");
if (rs.next()) {
    eventdate = rs.getString("date");
    eventtype = rs.getString("eventtype");
    venuename = rs.getString("venuename");
    venuecost = rs.getString("venuecost");
    guest = rs.getString("guest");
    fooditems = rs.getString("fooditems");
    foodcost = rs.getString("foodcost");
    eqitems = rs.getString("eqitems");
    eqcost = rs.getString("eqcost");
    totalcost = rs.getString("totalcost");

    taxAmount = Double.parseDouble(totalcost) * taxRate;
    grandTotal = Double.parseDouble(totalcost) + taxAmount;
}
%>

<div class="container mt-5 col-7">
<div class="card" style="background: url('/KiranEventManagement/images/bg1.jpeg') no-repeat center/cover; 
                             padding: 20px; 
                             border-radius: 10px; 
                             box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); 
                             border: 2px solid black;">
    
        <div class="card-header"><h4>Tax Invoice</h4></div>
        <div class="card-body">
            <h5>Invoice for Booking ID: <%= bookid %></h5>
            <p><b>Event Date:</b> <%= eventdate %></p>
            <p><b>Event Type:</b> <%= eventtype %></p>
            <p><b>Venue:</b> <%= venuename %> (Cost: $<%= venuecost %>)</p>
            <p><b>Guests:</b> <%= guest %></p>
            
            <h6>Food Items:</h6>
            <p><%= (fooditems.isEmpty()) ? "No food selected" : fooditems %> (Cost: $<%= foodcost %>)</p>
            
            <h6>Equipment Items:</h6>
            <p><%= (eqitems.isEmpty()) ? "No equipment selected" : eqitems %> (Cost: $<%= eqcost %>)</p>

            <hr/>
            <h6>Cost Summary:</h6>
            <p><b>Total Cost:</b> $<%= totalcost %></p>
            <p><b>Tax (5%):</b> $<%= String.format("%.2f", taxAmount) %></p>
            <p><b>Grand Total:</b> $<%= String.format("%.2f", grandTotal) %></p>

            <hr/>
            <h6>Payment Status: <span class="text-success">Paid</span></h6>
            
            <div class="text-right">
                <button onclick="window.print()" class="btn btn-primary">Print Invoice</button>
            </div>
        </div>
    </div>
</div>

<%@ include file="../footer.jsp"%>
