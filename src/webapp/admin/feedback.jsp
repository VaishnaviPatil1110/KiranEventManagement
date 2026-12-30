<%@page import="java.sql.ResultSet"%>
<%@ include file="../header.jsp" %>


<div class="container mt-5 col-7">
<div class="card" style="background: url('/KiranEventManagement/images/bg1.jpeg') no-repeat center/cover; 
                             padding: 20px; 
                             border-radius: 10px; 
                             box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); 
                             border: 2px solid black;">
 <div class="card-head text-center">
 <br>
 <h4>Feedback List
 </h4> 
 </div>
 <div class="card-body"></div>
<table id="table1" class="table table-bordered ">
<thead>
	<tr>
		<td> Feedback ID</td>
		<td> Customer Name</td>
		<td>Email</td>
		<td> Rating</td>
	    <td> Comments</td>
		<td> Date</td>
		
	</tr>

<%
ResultSet rs=db.getRows("select * from feedback");
while(rs.next()){
%>
	<tr>
		<td><%=rs.getString(1) %></td>
		<td><%=rs.getString(2) %></td>
		<td><%=rs.getString(3) %></td>
		<td><%=rs.getString(4) %></td>
		<td><%=rs.getString(5) %></td>
		<td><%=rs.getString(6) %></td>
		
		
		
	</tr>
<%
}
%>
</tbody>
</table>
</div>
</div>


<%@ include file="../footer.jsp"%>
<script>
$(function(){
	
	$("#table1").DataTable();
});
</script>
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

