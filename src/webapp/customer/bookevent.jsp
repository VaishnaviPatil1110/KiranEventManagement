<%@page import="java.sql.*"%>
<%@ include file="../header.jsp"%>

<%
String bookid = "", eventtype = "", venuename = "", eventdate = "", guest = "1", caterId = "", catername = "";
String venuecost = "0", foodcost = "0", eqcost = "0", totalcost = "0", fooditems = "", eqitems = "";
String selectedVenue = request.getParameter("venuename");
String selectedGuest = request.getParameter("Guest");
String selectedCater = request.getParameter("catererId"); // Fixed parameter name

// Fetch venue cost if a venue is selected
if (selectedVenue != null && !selectedVenue.isEmpty()) {
    ResultSet rs = db.getRows("SELECT VenueCost FROM venuemanage WHERE VenueID = ?", selectedVenue);
    if (rs.next()) {
        venuecost = rs.getString("VenueCost");
    }
}

// Process form submission and calculate total cost
if (request.getMethod().equalsIgnoreCase("POST")) {
    bookid = request.getParameter("BookId");
    eventtype = request.getParameter("EventType");
    eventdate = request.getParameter("Date");
    venuename = selectedVenue;
    guest = (selectedGuest != null && !selectedGuest.isEmpty()) ? selectedGuest : "1";
    caterId = selectedCater;

    int vCost = Integer.parseInt(venuecost);
    int fCost = 0;
    int eCost = 0;
    int guestCount = Integer.parseInt(guest);

    // Fetch caterer name
    if (caterId != null && !caterId.isEmpty()) {
        ResultSet rsCater = db.getRows("SELECT CaterName FROM caterers WHERE CaterId = ?", caterId);
        if (rsCater.next()) {
            catername = rsCater.getString("CaterName");
        }
        rsCater.close();
    }

    // Fetch selected food items
    String[] selectedFoodItems = request.getParameterValues("foodItems");
    if (selectedFoodItems != null) {
        fooditems = String.join(", ", selectedFoodItems);
        for (String foodId : selectedFoodItems) {
            ResultSet rsFood = db.getRows("SELECT FoodCost FROM foodmanage WHERE FoodID = ?", foodId);
            if (rsFood.next()) {
                fCost += rsFood.getInt("FoodCost") * guestCount;
            }
            rsFood.close();
        }
        foodcost = String.valueOf(fCost);
    }

    // Fetch selected equipment items
    String[] selectedEquipmentItems = request.getParameterValues("equipmentItems");
    if (selectedEquipmentItems != null) {
        eqitems = String.join(", ", selectedEquipmentItems);
        for (String eqId : selectedEquipmentItems) {
            ResultSet rsEq = db.getRows("SELECT EqCost FROM equipmentmanage WHERE EqID = ?", eqId);
            if (rsEq.next()) {
                eCost += rsEq.getInt("EqCost");
            }
            rsEq.close();
        }
        eqcost = String.valueOf(eCost);
    }

    // Calculate total cost
    totalcost = String.valueOf(vCost + fCost + eCost);
}

// Insert data into the database
if (request.getParameter("btnsubmit") != null && request.getParameter("btnsubmit").equals("Save")) {
    db.executeSql("INSERT INTO book (date, eventtype, venuename, venuecost, guest, catername, fooditems, foodcost, eqitems, eqcost, totalcost) " +
                  "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
                  eventdate, eventtype, venuename, venuecost, guest, catername, fooditems, foodcost, eqitems, eqcost, totalcost);
    response.sendRedirect("payment.jsp?bookid=" + bookid + "&totalcost=" + totalcost);
}
%>

<div class="container mt-5">
    <div class="card" style="background: url('/KiranEventManagement/images/bg1.jpeg') no-repeat center/cover; padding: 20px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); border: 2px solid black;">
        <div class="card-header"><h4>Booking Form</h4></div>
        <div class="card-body">
            <form action="" method="POST">
                <input type="hidden" name="BookId" value="<%= bookid %>"/>
                <div class="row">
                    
                    <!-- Left Side -->
                    <div class="col-md-6">
                        <div class="form-group">
                            <label>Event Date</label>
                            <input type="date" name="Date" value="<%= eventdate %>" class="form-control"style="border: 2px solid black;" required/>
                        </div>

                        <div class="form-group">
                            <label>Event Type</label>
                            <input type="text" name="EventType" value="<%= eventtype %>" class="form-control"style="border: 2px solid black;" required/>
                        </div>

                        <div class="form-group">
                            <label>Venue Name</label>
                            <select name="venuename" class="form-control" required style="border: 2px solid black;"onchange="this.form.submit()">
                                <option value="">Select Venue</option>
                                <%
                                    ResultSet rs = db.getRows("SELECT * FROM venuemanage");
                                    while (rs.next()) {
                                %>
                                <option value="<%= rs.getString("VenueID") %>" <%= selectedVenue != null && selectedVenue.equals(rs.getString("VenueID")) ? "selected" : "" %>>
                                    <%= rs.getString("VenueName") %>
                                </option>
                                <%
                                    }
                                %>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Venue Cost</label>
                            <input type="text" name="VenueCost" value="<%= venuecost %>" class="form-control"style="border: 2px solid black;" readonly/>
                        </div>

                        <div class="form-group">
                            <label>Guest</label>
                            <input type="number" name="Guest" value="<%= guest %>" class="form-control" style="border: 2px solid black;"required onchange="this.form.submit()"/>
                        </div>

                        <div class="form-group">
                            <label>Caterer</label>
                            <select name="catererId" class="form-control" style="border: 2px solid black;"required>
                                <option value="">Select Caterer</option>
                                <%
                                    rs = db.getRows("SELECT * FROM caterers");
                                    while (rs.next()) {
                                %>
                                <option value="<%= rs.getString("CaterId") %>" <%= selectedCater != null && selectedCater.equals(rs.getString("CaterId")) ? "selected" : "" %>>
                                    <%= rs.getString("CaterName") %>
                                </option>
                                <%
                                    }
                                %>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Food Items</label>
                            <%
                                rs = db.getRows("SELECT * FROM foodmanage");
                                while (rs.next()) {
                            %>
                            <div class="form-check">
                                <input type="checkbox" name="foodItems" value="<%= rs.getString(1) %>" style="border: 2px solid black;"class="form-check-input"
                                <%= request.getParameterValues("foodItems") != null && java.util.Arrays.asList(request.getParameterValues("foodItems")).contains(rs.getString(1)) ? "checked" : "" %>
                                onchange="this.form.submit()">
                                <label class="form-check-label"><%= rs.getString(2) %></label>
                            </div>
                            <%
                                }
                            %>
                        </div>
                    </div>

                    <!-- Right Side -->
                    <div class="col-md-6">
                        <div class="form-group">
                            <label>Food Cost</label>
                            <input type="text" name="FoodCost" value="<%= foodcost %>" class="form-control" style="border: 2px solid black;"readonly/>
                        </div>

                        <div class="form-group">
                            <label>Equipment Items</label>
                            <%
                                rs = db.getRows("SELECT * FROM equipmentmanage");
                                while (rs.next()) {
                            %>
                            <div class="form-check">
                                <input type="checkbox" name="equipmentItems" value="<%= rs.getString(1) %>" style="border: 2px solid black;"class="form-check-input"
                                <%= request.getParameterValues("equipmentItems") != null && java.util.Arrays.asList(request.getParameterValues("equipmentItems")).contains(rs.getString(1)) ? "checked" : "" %>
                                onchange="this.form.submit()">
                                <label class="form-check-label"><%= rs.getString(2) %></label>
                            </div>
                            <%
                                }
                            %>
                        </div>

                        <div class="form-group">
                            <label>Equipment Cost</label>
                            <input type="text" name="EqCost" value="<%= eqcost %>" style="border: 2px solid black;"class="form-control" readonly/>
                        </div>

                        <div class="form-group">
                            <label><b>Total Cost (Including Venue, Food, Equipment)</b></label>
                            <input type="text" name="TotalCost" value="<%= totalcost %>" style="border: 2px solid black;"class="form-control" readonly/>
                        </div>
<br>
                        <div class="form-group">
                            <button type="submit" name="btnsubmit" value="Save" class="btn btn-primary btn-block">Save</button>
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>
<%@ include file="../footer.jsp"%>
