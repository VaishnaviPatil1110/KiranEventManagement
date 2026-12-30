<%@page import="java.sql.ResultSet"%>
<%@ include file="header.jsp" %>
<%
    if(request.getParameter("btnsubmit")!=null){
    	String name=request.getParameter("name");
        String emailid=request.getParameter("emailid");
        String mobileno=request.getParameter("mobileno");
        String password=request.getParameter("password");
        String cpassword=request.getParameter("cpassword");
if(password.equals(cpassword)){
        db.executeSql("insert into customerlogin(name,emailid,mobileno,password) values(?,?,?,?)",name,emailid,mobileno,password);
    	msg="Register Successfully";

}else{
	msg="Old password and Confirm password mismatch";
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
    <h4>Customer Login/Registration</h4>
    </div>
     <div class="card-body">
     <form>
     
      <div class="form-group">
      <h5>Name</h5>
      <input type="text" name="name" placeholder="Name" class="form-control"style="border: 2px solid black;"
       required/>
      </div>
      
      <div class="form=group">
      <h5>Emailid</h5>
      <input type="email" name="emailid" placeholder="EmailId" class="form-control" style="border: 2px solid black;"
      required/>
      </div>
      
      <div class="form=group">
      <h5>Mobile No</h5>
      <input type="text" name="mobileno" placeholder="Mobile Number" class="form-control"style="border: 2px solid black;"
       required/>
      </div>
      
      <div class="form=group">
      <h5>Password</h5>
      <input type="password" name="password" placeholder="Password" class="form-control"style="border: 2px solid black;"
       required/>
      </div>
      
      <div class="form=group">
      <h5>Confirm Password</h5>
      <input type="password" name="cpassword" placeholder="Confirm Password" class="form-control"style="border: 2px solid black;"
       required/>
      </div>
      
      
      
      <br>
      <div class="form-group">
      <input type="submit" name="btnsubmit" value="Submit" class="btn btn-primary"/>
      <input type="reset" name="btnreset" value="Reset" class="btn btn-info"/>
      </div>
     </form>
     </div>
   </div>
  </div>


<%@ include file="footer.jsp"%>