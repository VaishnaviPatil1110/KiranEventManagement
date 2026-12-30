<%@page import="java.sql.ResultSet"%>
<%@ include file="../header.jsp" %>

<%
String caterName = "", address = "", contactNumber = "", caterId = "", btnsave = "Add";
msg="";
if (request.getParameter("btnsubmit") != null) {
    caterId = request.getParameter("CaterId");
    caterName = request.getParameter("CaterName");
    address = request.getParameter("Address");
    contactNumber = request.getParameter("ContactNumber");

    if ("Add".equals(request.getParameter("btnsubmit"))) {
        db.executeSql("INSERT INTO caterers (CaterName, Address, ContactNumber) VALUES (?, ?, ?)", caterName, address, contactNumber);
    	msg="Record Added Successfully!";
} else {
        db.executeSql("UPDATE caterers SET CaterName=?, Address=?, ContactNumber=? WHERE CaterId=?", caterName, address, contactNumber, caterId);
    	msg="Record Updated Successfully!";

}
    response.sendRedirect("addcaters.jsp");
}

if (request.getParameter("did") != null) {
    caterId = request.getParameter("did");
    db.executeSql("DELETE FROM caterers WHERE CaterId=?", caterId);
	msg="Record Deleted Successfully!";

    response.sendRedirect("addcaters.jsp");
}

if (request.getParameter("eid") != null) {
    caterId = request.getParameter("eid");
    ResultSet rs = db.getRows("SELECT * FROM caterers WHERE CaterId=?", caterId);
    if (rs.next()) {
        caterId = rs.getString("CaterId");
        caterName = rs.getString("CaterName");
        address = rs.getString("Address");
        contactNumber = rs.getString("ContactNumber");
        btnsave = "Update";
    }
}
%>

<div class="container mt-5 col-12">
    <div class="card" style="background: url('/KiranEventManagement/images/bg1.jpeg') no-repeat center/cover; padding: 20px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); border: 2px solid black;">
        <div class="card-header">
            <h5>Caterers Management</h5>
        </div>
        <div class="card-body">
            <div class="row">
                <div class="col-md-6">
                    <form action="addcaters.jsp" method="POST">
                        <input type="hidden" name="CaterId" value="<%= caterId %>"/>

                        <div class="form-group">
                            <label>Caterer Name</label>
                            <input type="text" name="CaterName" value="<%= caterName %>" class="form-control"style="border: 2px solid black;" required/>
                        </div>

                        <div class="form-group">
                            <label>Address</label>
                            <input type="text" name="Address" value="<%= address %>" class="form-control" style="border: 2px solid black;" required/>
                        </div>

                        <div class="form-group">
                            <label>Contact Number</label>
                            <input type="text" name="ContactNumber" value="<%= contactNumber %>" class="form-control" required pattern="\d{10}" title="Enter a valid 10-digit phone number"style="border: 2px solid black;"/>
                        </div>

                        <div class="form-group mt-3">
                            <input type="submit" name="btnsubmit" value="<%= btnsave %>" class="btn btn-primary "/>
                            <button type="reset" class="btn btn-warning ">Reset</button>
                        </div>
                    </form>
                     <%=msg %>
                    
                </div>

                <div class="col-md-6">
                    <h5>Caterers List</h5>
                    <table id="table1" class="table table-bordered">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Address</th>
                                <th>Contact</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                            ResultSet rs = db.getRows("SELECT * FROM caterers");
                            while (rs.next()) {
                            %>
                                <tr>
                                    <td><%= rs.getString("CaterId") %></td>
                                    <td><%= rs.getString("CaterName") %></td>
                                    <td><%= rs.getString("Address") %></td>
                                    <td><%= rs.getString("ContactNumber") %></td>
                                    <td>
                                        <a href="addcaters.jsp?eid=<%= rs.getString("CaterId") %>" class="btn btn-info btn-sm">Edit</a>
                                        <a href="addcaters.jsp?did=<%= rs.getString("CaterId") %>" class="btn btn-danger btn-sm">Delete</a>
                                    </td>
                                </tr>
                            <%
                            }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="../footer.jsp" %>

<script>
document.addEventListener("DOMContentLoaded", function() {
    $("#table1").DataTable({ "pageLength": 10 });
});
</script>

<style>
    #table1 th, #table1 td {
        border: 2px solid black !important;
        text-align: center;
        padding: 4px;
        font-size: 12px;
    }

    .btn-sm {
        padding: 2px 6px;
        font-size: 10px;
    }
</style>
