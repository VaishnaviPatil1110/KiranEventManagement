<%@page import="javazoom.upload.UploadFile"%>
<%@page import="javazoom.upload.MultipartFormDataRequest"%>
<%@page import="javazoom.upload.UploadBean"%>
<%@page import="java.util.Hashtable"%>
<%@page import="java.sql.ResultSet"%>
<%@ include file="../header.jsp" %>

<%
String foodname = "", foodid = "", foodcost = "", image = "", fname = "";
String btnsave = "Save";
String title = "Food Management";
String path = request.getRealPath("/images/");
UploadBean upbean = new UploadBean();
upbean.setFolderstore(path);

if (MultipartFormDataRequest.isMultipartFormData(request)) {
    MultipartFormDataRequest mrequest = new MultipartFormDataRequest(request);
    foodid = mrequest.getParameter("FoodId");
    foodname = mrequest.getParameter("FoodName");
    foodcost = mrequest.getParameter("FoodCost");

    Hashtable ht = mrequest.getFiles();
    if (ht != null && ht.size() > 0) {
        UploadFile uf = (UploadFile) ht.get("image");
        if (uf != null && uf.getFileName() != null && !uf.getFileName().isEmpty()) {
            fname = uf.getFileName();
            upbean.store(mrequest, "image");
        }
    }

    if ("Save".equals(mrequest.getParameter("btnsubmit"))) {
        db.executeSql("INSERT INTO foodmanage(FoodName, FoodCost) VALUES(?, ?)", foodname, foodcost);
    	msg="Record Added Successfully!";

    } else {
        foodid = mrequest.getParameter("FoodId");
        db.executeSql("UPDATE foodmanage SET FoodName=?, FoodCost=? WHERE FoodId=?", foodname, foodcost, foodid);
    	msg="Record Updated Successfully!";

    }
    response.sendRedirect("foodmanage.jsp");
}

if (request.getParameter("did") != null) {
    foodid = request.getParameter("did");
    db.executeSql("DELETE FROM foodmanage WHERE FoodId=?", foodid);
	msg="Record Deleted Successfully!";

    response.sendRedirect("foodmanage.jsp");
}

if (request.getParameter("eid") != null) {
    foodid = request.getParameter("eid");
    ResultSet rs = db.getRows("SELECT * FROM foodmanage WHERE FoodId=?", foodid);
    if (rs.next()) {
        foodid = rs.getString("FoodId");
        foodname = rs.getString("FoodName");
        foodcost = rs.getString("FoodCost");
        btnsave = "Update";
    }
}
%>

<div class="container mt-5 col-12">
    <div class="card" style="background: url('/KiranEventManagement/images/bg1.jpeg') no-repeat center/cover; padding: 20px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); border: 2px solid black;">
        <div class="card-header">
            <h4><%= title %></h4>
        </div>
        <div class="card-body">
            <div class="row">
                <div class="col-md-6">
                    <form action="foodmanage.jsp" method="POST" enctype="multipart/form-data">
                        <input type="hidden" name="FoodId" value="<%= foodid %>"/>
                        <div class="form-group">
                            <label>Food Name</label>
                            <input type="text" name="FoodName" value="<%= foodname %>" class="form-control"style="border: 2px solid black;" required/>
                        </div>
                        <div class="form-group">
                            <label>Food Cost</label>
                            <input type="text" name="FoodCost" value="<%= foodcost %>" class="form-control"style="border: 2px solid black;" required/>
                        </div>
                        <div class="form-group mt-3">
                            <input type="submit" name="btnsubmit" value="<%= btnsave %>" class="btn btn-primary "/>
                            <button type="reset" class="btn btn-warning ">Reset</button>
                        </div>
                    </form>
                </div>
                <div class="col-md-6">
                    <h5>Food List</h5>
                    <table id="table1" class="table table-bordered">
                        <thead>
                            <tr>
                                <th>Food ID</th>
                                <th>Food Name</th>
                                <th>Food Cost</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% ResultSet rs = db.getRows("SELECT * FROM foodmanage");
                            while (rs.next()) { %>
                                <tr>
                                    <td><%= rs.getString("FoodId") %></td>
                                    <td><%= rs.getString("FoodName") %></td>
                                    <td><%= rs.getString("FoodCost") %></td>
                                    <td>
                                        <a href="foodmanage.jsp?eid=<%= rs.getString("FoodId") %>" class="btn btn-info btn-sm">Edit</a>
                                        <a href="foodmanage.jsp?did=<%= rs.getString("FoodId") %>" class="btn btn-danger btn-sm">Delete</a>
                                    </td>
                                </tr>
                            <% } %>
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
