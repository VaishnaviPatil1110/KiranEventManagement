<script src="/KiranEventManagement/js/sweetalert.min.js"></script>
<script src="/KiranEventManagement/js/jquery-3.6.0"></script>
<script src="/KiranEventManagement/js/DataTables/datatables.js"></script>
<script type="text/javascript">


<%

if(!msg.equals("")){
%>
swal("Kiran Event Management","<%=msg %>","success");
<%
}
%>
</script>


</body>
</html>