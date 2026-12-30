<%@ include file="../header.jsp" %>
<%
if(request.getParameter("btnchange")!=null){
	String opassword=request.getParameter("opassword");
    String npassword=request.getParameter("npassword");
	String cpassword=request.getParameter("cpassword");
	String password=session.getAttribute("password")+"";
	String emailid=session.getAttribute("username")+"";

	if(password.equals(opassword)){
           if(npassword.equals(cpassword)){
    		session.setAttribute("password", npassword);
            db.executeSql("update customerlogin set password=? where emailid=?", npassword,emailid);
            msg="Password change";
    }else{
    		msg="New and Confirm Password Mismatch";
    	}
}else{
	msg="Enter correct old password";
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
<h4>Change password</h4>
</div>
 <div class="card-body">
 <form>
 <%=msg %>
  <div class="form-group">
  <h5>Old Password</h5>
  <input type="password" name="opassword" placeholder="Old password" class="form-control" style="border: 2px solid black;"
  required/>
  </div>
  
  <div class="form=group">
  <h5> New Password</h5>
  <input type="password" name="npassword" placeholder="New password" class="form-control"style="border: 2px solid black;"
   required/>
  </div>
  
   <div class="form=group">
  <h5> Confirm Password</h5>
  <input type="password" name="cpassword" placeholder="Confirm password" class="form-control" style="border: 2px solid black;"
  required/>
  </div>
 
  <br>
  <div class="form-group">
  <input type="submit" name="btnchange" value="Change" class="btn btn-primary"/>
  <input type="reset" name="btnreset" value="Reset" class="btn btn-info"/>
  </div>
 </form>
 <%=msg %>
 </div>
</div>
</div>
<%@ include file="../footer.jsp"%>