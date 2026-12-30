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
        <h5>Caterers List</h5>
        <table id="table1" class="table table-bordered">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Address</th>
                                <th>Contact</th>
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
                                    </tr>
                            <%
                            }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        
<%@ include file="../footer.jsp" %>

<script>
document.addEventListener("DOMContentLoaded", function() {
    $("#table1").DataTable({ "pageLength": 5});
});
</script>

<%@ include file="../footer.jsp"%>
<script>
$(function(){
	
	$("#table1").DataTable();
});
</script>
