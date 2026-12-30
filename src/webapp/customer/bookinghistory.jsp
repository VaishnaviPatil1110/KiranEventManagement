<%@page import="java.sql.ResultSet"%>
<%@ include file="../header.jsp"%>
<%

if ("customer".equals(session.getAttribute("type"))) {
    String email = (String) session.getAttribute("username");

%>
<div class="container mt-5 col-12">
    <div class="card" style="background: url('/KiranEventManagement/images/bg1.jpeg') no-repeat center/cover; 
                             padding: 20px; 
                             border-radius: 10px; 
                             box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); 
                             border: 2px solid black;">
   
        <div class="card-body">
            <br>
            <h4>Booking History:</h4>
            <br>
            <div>
                <table id="table1" class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Booking ID</th>
                            <th>Date</th>
                            <th>Event Type</th>
                            <th>Venue Name</th>
                            <th>Venue Cost</th>
                            <th>Guest</th>
                                                        <th>Caterers</th>
                            
                            <th>Food Items</th>
                            <th>Food Cost</th>
                            <th>Equipment Items</th>
                            <th>Equipment Cost</th>
                            <th>Total Cost</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        ResultSet rs = db.getRows("select * from book");
                        while (rs.next()) {
                        %>
                        <tr>
                            <td><%= rs.getString(1) %></td>
                            <td><%= rs.getString(2) %></td>
                            <td><%= rs.getString(3) %></td>
                            <td><%= rs.getString(4) %></td>
                            <td><%= rs.getString(5) %></td>
                            <td><%= rs.getString(6) %></td>
                            <td><%= rs.getString(7) %></td>
                            <td><%= rs.getString(8) %></td>
                            <td><%= rs.getString(9) %></td>
                            <td><%= rs.getString(10) %></td>
                            <td><%= rs.getString(11) %></td>
                                                        <td><%= rs.getString(12) %></td>
                            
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

<%@ include file="../footer.jsp"%>

<!-- DataTable Script -->
<script>
    $(function () {
        $("#table1").DataTable();
    });
</script>
<%} %>
<!-- Custom CSS for Black Borders -->
<style>
    /* Black borders for table rows and columns */
    #table1, #table1 th, #table1 td {
        border: 2px solid black !important;
        text-align: center;
    }

    /* Add spacing for better appearance */
    #table1 th, #table1 td {
        padding: 10px;
    }
</style>
