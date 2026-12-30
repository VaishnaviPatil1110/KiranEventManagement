<%@page import="javazoom.upload.UploadFile"%>
<%@page import="javazoom.upload.MultipartFormDataRequest"%>
<%@page import="javazoom.upload.UploadBean"%>
<%@page import="java.util.Hashtable"%>
<%@page import="java.sql.ResultSet"%>
<%@ include file="../header.jsp" %>

<%
String venuename = "", venueid = "", venuecost = "", image = "", venueplace = "", venuecontact = "", fname = "";
String btnsave = "Save";
String title = "Venue Management";
String path = request.getRealPath("/images/");
UploadBean upbean = new UploadBean();
upbean.setFolderstore(path);

if (MultipartFormDataRequest.isMultipartFormData(request)) {
    MultipartFormDataRequest mrequest = new MultipartFormDataRequest(request);
    venueid = mrequest.getParameter("VenueId");
    venuename = mrequest.getParameter("VenueName");
    venueplace = mrequest.getParameter("VenuePlace");
    venuecost = mrequest.getParameter("VenueCost");
    venuecontact = mrequest.getParameter("VenueContact");

    Hashtable ht = mrequest.getFiles();
    if (ht != null && ht.size() > 0) {
        UploadFile uf = (UploadFile) ht.get("image");
        if (uf != null && uf.getFileName() != null && !uf.getFileName().isEmpty()) {
            fname = uf.getFileName();
            upbean.store(mrequest, "image");
        }
    }

    if ("Save".equals(mrequest.getParameter("btnsubmit"))) {
        db.executeSql("INSERT INTO venuemanage(VenueName, VenuePlace, VenueCost, VenueContact, Images) VALUES(?, ?, ?, ?, ?)", venuename, venueplace, venuecost, venuecontact, fname);
    	msg="Record Added Successfully!";
    } else {
        db.executeSql("UPDATE venuemanage SET VenueName=?, VenuePlace=?, VenueCost=?, VenueContact=?, Images=? WHERE VenueId=?", venuename, venueplace, venuecost, venuecontact, fname, venueid);
    	msg="Record Updated Successfully!";
    }
    response.sendRedirect("venuemanage.jsp?" );
}

if (request.getParameter("did") != null) {
    venueid = request.getParameter("did");
    db.executeSql("DELETE FROM venuemanage WHERE VenueId=?", venueid);
	msg="Record Deleted Successfully!";
    response.sendRedirect("venuemanage.jsp? ");
}

if (request.getParameter("eid") != null) {
    venueid = request.getParameter("eid");
    ResultSet rs = db.getRows("SELECT * FROM venuemanage WHERE VenueId=?", venueid);
    if (rs.next()) {
        venueid = rs.getString("VenueId");
        venuename = rs.getString("VenueName");
        venueplace = rs.getString("VenuePlace");
        venuecost = rs.getString("VenueCost");
        venuecontact = rs.getString("VenueContact");
        fname = rs.getString("Images");
        btnsave = "Update";
    }
}
%>

<div class="container mt-5 col-12">
    <% if (request.getParameter("msg") != null) { %>
        <div class="alert alert-success"><%= request.getParameter("msg") %></div>
    <% } %>
    <div class="card" style="background: url('/KiranEventManagement/images/bg1.jpeg') no-repeat center/cover; padding: 20px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); border: 2px solid black;">
        <div class="card-header">
            <h4><%= title %></h4>
        </div>
        <div class="card-body">
            <div class="row">
                <div class="col-md-6">
                    <form action="venuemanage.jsp" method="POST" enctype="multipart/form-data">
                        <input type="hidden" name="VenueId" value="<%= venueid %>"/>
                        <div class="form-group">
                            <label>Venue Name</label>
                            <input type="text" name="VenueName" value="<%= venuename %>" class="form-control"style="border: 2px solid black;" required/>
                        </div>
                        <div class="form-group">
                            <label>Venue Place</label>
                            <input type="text" name="VenuePlace" value="<%= venueplace %>" class="form-control" style="border: 2px solid black;"required/>
                        </div>
                        <div class="form-group">
                            <label>Venue Cost</label>
                            <input type="text" name="VenueCost" value="<%= venuecost %>" class="form-control"style="border: 2px solid black;" required/>
                        </div>
                        <div class="form-group">
                            <label>Venue Contact</label>
                            <input type="text" name="VenueContact" value="<%= venuecontact %>" class="form-control"style="border: 2px solid black;" required pattern="\d{10}"/>
                        </div>
                        <div class="form-group">
                            <label>Images</label>
                            <input type="file" name="image" class="form-control"style="border: 2px solid black;"/>
                        </div>
                        <div class="form-group mt-3">
                            <input type="submit" name="btnsubmit" value="<%= btnsave %>" class="btn btn-primary "/>
                            <button type="reset" class="btn btn-warning ">Reset</button>
                        </div>
                    </form>
                </div>
                <div class="col-md-6">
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
                                <th>Action</th>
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
                                    <td><%= rs.getString("Images") %></td>
                                    <td>
                                        <a href="venuemanage.jsp?eid=<%= rs.getString("VenueId") %>" class="btn btn-info btn-xs">Edit</a>
                                        <a href="venuemanage.jsp?did=<%= rs.getString("VenueId") %>" class="btn btn-danger btn-xs">Delete</a>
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
