<%-- 
    Document   : Change
    Created on : 7 Feb, 2022, 12:25:40 AM
    Author     : 91907
--%>
<%@include file="SessionValidator.jsp" %>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="connect"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit profile</title>
    </head>
    <%
        
        if (request.getParameter("btnsave") != null) {
            String Name = request.getParameter("txtname");
            String Contact = request.getParameter("txtcontact");
            String Address = request.getParameter("txtaddress");
            String Email = request.getParameter("txtemail");


                String upQry = "update tbl_user set user_name='" + Name + "',user_contact='" + Contact + "',user_address='" + Address + "',user_email='" + Email + "' where user_id='" + session.getAttribute("userid") + "'";
                out.println(upQry);
                if (connect.executeCommand(upQry)) {
                    response.sendRedirect("Editprofile.jsp");  

                }
                {
                    out.println("<script>alert('Updated')</script>");
                } 
                
        }
                %>
          <body>
               <%@include file="Header.jsp" %>
                <br><br><br><br><br><br><br>  
          <form name="frmEditprofile" method="post">  
          <table border = "1" align = "center">
                       
    <%
                 String selc = "select * from tbl_user where user_id='" + session.getAttribute("userid") + "'";
                ResultSet rs = connect.selectCommand(selc);

                if (rs.next()) {
    %>


    <tr>
        <td>Name</td>
        <td><input type="text" name="txtname" placeholder="Enter name" value="<%=rs.getString("user_name")%>" required="required"></td>
    </tr>
    <tr>
        <td>Contact</td>
        <td><input type="text" name="txtcontact" placeholder="Enter contact" value="<%=rs.getString("user_contact")%>" required="required"></td>
    </tr>
    <tr>
        <td>Address</td>
        <td><input type="text" name="txtaddress" placeholder="Enter address" value="<%=rs.getString("user_address")%>" required="required"></td>
    </tr>
    <tr>
        <td>Email</td>
        <td><input type="text" name="txtemail" placeholder="Enter email" value="<%=rs.getString("user_email")%>" required="required"></td>
    </tr>
    <tr>
        <td colspan="2" align="center">
            <input type="submit" name="btnsave" value="Update">
        </td>
    </tr>
    <%
        }
    %>
</table>
</form>
</body>
<br><br><br><br><br><br>
    <%@include file="Footer.jsp" %>
</html>
