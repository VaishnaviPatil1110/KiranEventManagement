<%@page import="javazoom.upload.UploadFile"%>
<%@page import="javazoom.upload.MultipartFormDataRequest"%>
<%@page import="javazoom.upload.UploadBean"%>
<%@page import="java.util.Hashtable"%>
<%@page import="java.sql.ResultSet"%>
<%@ include file="../header.jsp" %>

<%
String eqname = "", eqid = "", eqcost = "", image = "", fname = "";
String btnsave = "Save";
msg="";
String title = "Equipment Management";
String path = request.getRealPath("/images/");
UploadBean upbean = new UploadBean();
upbean.setFolderstore(path);

if (MultipartFormDataRequest.isMultipartFormData(request)) {
    MultipartFormDataRequest mrequest = new MultipartFormDataRequest(request);
    eqid = mrequest.getParameter("EqId");
    eqname = mrequest.getParameter("EqName");
    eqcost = mrequest.getParameter("EqCost");

    Hashtable ht = mrequest.getFiles();
    if (ht != null && ht.size() > 0) {
        UploadFile uf = (UploadFile) ht.get("image");
        if (uf != null && uf.getFileName() != null && !uf.getFileName().isEmpty()) {
            fname = uf.getFileName();
            upbean.store(mrequest, "image");
        }
    }

    if ("Save".equals(mrequest.getParameter("btnsubmit"))) {
        db.executeSql("INSERT INTO equipmentmanage(EqName, EqCost) VALUES(?, ?)", eqname, eqcost);
    	msg="Record Added Successfully!";

    } else {
        eqid = mrequest.getParameter("EqId");
        db.executeSql("UPDATE equipmentmanage SET EqName=?, EqCost=? WHERE EqId=?", eqname, eqcost, eqid);
    	msg="Record Updated Successfully!";

    }
    response.sendRedirect("eqipmentmanage.jsp");
}

if (request.getParameter("did") != null) {
    eqid = request.getParameter("did");
    db.executeSql("DELETE FROM equipmentmanage WHERE EqId=?", eqid);
	msg="Record Deleted Successfully!";

    response.sendRedirect("eqipmentmanage.jsp");
}

if (request.getParameter("eid") != null) {
    eqid = request.getParameter("eid");
    ResultSet rs = db.getRows("SELECT * FROM equipmentmanage WHERE EqId=?", eqid);
    if (rs.next()) {
        eqid = rs.getString("EqId");
        eqname = rs.getString("EqName");
        eqcost = rs.getString("EqCost");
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
                    <form action="eqipmentmanage.jsp" method="POST" enctype="multipart/form-data">
                        <input type="hidden" name="EqId" value="<%= eqid %>"/>
                        <div class="form-group">
                            <label>Equipment Name</label>
                            <input type="text" name="EqName" value="<%= eqname %>" class="form-control"style="border: 2px solid black;" required/>
                        </div>
                        <div class="form-group">
                            <label>Equipment Cost</label>
                            <input type="text" name="EqCost" value="<%= eqcost %>" class="form-control"style="border: 2px solid black;" required/>
                        </div>
                        <div class="form-group mt-3">
                            <input type="submit" name="btnsubmit" value="<%= btnsave %>" class="btn btn-primary "/>
                            <button type="reset" class="btn btn-warning ">Reset</button>
                        </div>
                    </form>
                </div>
                <div class="col-md-6">
                    <h5>Equipment List</h5>
                    <table id="table1" class="table table-bordered">
                        <thead>
                            <tr>
                                <th>Equipment ID</th>
                                <th>Equipment Name</th>
                                <th>Equipment Cost</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% ResultSet rs = db.getRows("SELECT * FROM equipmentmanage");
                            while (rs.next()) { %>
                                <tr>
                                    <td><%= rs.getString("EqId") %></td>
                                    <td><%= rs.getString("EqName") %></td>
                                    <td><%= rs.getString("EqCost") %></td>
                                    <td>
                                        <a href="eqipmentmanage.jsp?eid=<%= rs.getString("EqId") %>" class="btn btn-info btn-sm">Edit</a>
                                        <a href="eqipmentmanage.jsp?did=<%= rs.getString("EqId") %>" class="btn btn-danger btn-sm">Delete</a>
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
    $("#table1").DataTable({ "pageLength": 5 });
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
