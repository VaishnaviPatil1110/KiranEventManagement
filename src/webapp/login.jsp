<%@page import="java.sql.ResultSet"%>
<%@ include file="header.jsp" %>
<%
    if(request.getParameter("btnlogin")!=null){
         username = request.getParameter("username");
        String password = request.getParameter("password");
        if(username.contains("admin")){
            ResultSet rs=db.getRows("select * from adminlogin where username=? and password=?", username, password);
            if(rs.next()){
                msg="Login Successfully";
                session.setAttribute("username", username);
                session.setAttribute("password", password);
                session.setAttribute("type", "admin");
                response.sendRedirect("/KiranEventManagement/admin/admin.jsp");
            } else {
                msg="Invalid Username and Password";
                session.setAttribute("username", null);
                session.setAttribute("password", null);
                session.setAttribute("type", null);
            }
        } else {
            ResultSet rs=db.getRows("select * from customerlogin where emailid=? and password=?", username, password);
            if(rs.next()){
                msg="Login Successfully";
                session.setAttribute("username", username);
                session.setAttribute("password", password);
                session.setAttribute("type", "customer");
                response.sendRedirect("/KiranEventManagement/customer/customer.jsp");
            } else {
                msg="Invalid Username and Password";
                session.setAttribute("username", null);
                session.setAttribute("password", null);
                session.setAttribute("type", null);
            }
        }
    }
%>

<div class="container mt-5 col-7">
    <div class="card" style="background: url('/KiranEventManagement/images/bg1.jpeg') no-repeat center/cover; 
                             padding: 20px; 
                             border-radius: 10px; 
                             box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); 
                             border: 2px solid black;">
        <div class="card-head">
            <h4>Login Form</h4>
        </div>
        <div class="card-body">
            <form>
                <div class="form-group">
                    <h5>Username/EmailId</h5>
                    <input type="text" name="username" placeholder="Username/EmailId" class="form-control" required 
                           style="border: 2px solid black;"/>
                </div>

                <div class="form-group">
                    <h5>Password</h5>
                    <input type="password" name="password" placeholder="Password" class="form-control" required 
                            style="border: 2px solid black;"/>
                </div>

                <div class="form-group">
                    <br>
                    <input type="submit" name="btnlogin" value="Login" class="btn btn-success" />
                    <input type="reset" name="btnreset" value="Reset" class="btn btn-warning" />
                </div>
            </form>
            <%= msg %>
        </div>
    </div>
</div>
<%@ include file="footer.jsp" %>
