<%@page import="java.sql.ResultSet"%>
<%@ include file="../header.jsp" %>

<style>
    
    /* Style the card */
    .card {
        background: url('/KiranEventManagement/images/bg1.jpeg') no-repeat center/cover;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        border: 2px solid black;
        text-align: center;
    }

    /* Center the table */
    .table-container {
        display: flex;
        justify-content: center;
        align-items: center;
        width: 100%;
        margin-top: 20px;
    }

    #table1 {
        margin: auto;
        border-collapse: collapse;
        width: 80%;
    }

    #table1 th, #table1 td {
        border: 2px solid black !important;
        text-align: center;
        padding: 8px;
        font-size: 14px;
    }
</style>

<div class="card align-center">
    <div class="card-head text-center">
        <h5>Venue List</h5>
        <table id="table1" class="table table-bordered table-sm">
            <thead>
                <tr>
                    <th>Venue ID</th>
                    <th>Venue Name</th>
                    <th>Venue Place</th>
                    <th>Venue Cost</th>
                    <th>Venue Contact</th>
                    <th>Images</th>
                </tr>
            </thead>
            <tbody>
                <% ResultSet rs = db.getRows("SELECT * FROM venuemanage");
                while (rs.next()) { %>
                    <tr>
                        <td><%= rs.getString("VenueId") %></td>
                        <td><%= rs.getString("VenueName") %></td>
                        <td><%= rs.getString("VenuePlace") %></td>
                        <td><%= rs.getString("VenueCost") %></td>
                        <td><%= rs.getString("VenueContact") %></td>
                        <td>
                            <img src="/KiranEventManagement/images/<%= rs.getString(6) %>" width="70" height="70">
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="../footer.jsp" %>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        $("#table1").DataTable({
            "pageLength": 5
        });
    });
</script>
