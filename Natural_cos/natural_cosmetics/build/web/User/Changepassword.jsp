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
        <title>JSP Page</title>
    </head>
    <body>
        <%
        
        if (request.getParameter("btnsave") != null) 
        {
            String Password = request.getParameter("txtcurrentpassword");
            
             String selc = "select * from tbl_user where user_id='" + session.getAttribute("userid") + "' and user_password='"+Password+"'";
            ResultSet rs = connect.selectCommand(selc);

            if (rs.next()){
                if(request.getParameter("txtnewpassword").equals(request.getParameter("txtconfirmpassword")))
                {
                String upQry = "update tbl_user set user_password='"+ request.getParameter("txtnewpassword") +"' where user_id='" + session.getAttribute("userid") + "'";
                out.println(upQry);
                if (connect.executeCommand(upQry)) {  

                }
                }
                else
                {
                    out.println("<script>alert('Changed')</script>");
                }
            }
            else{
                out.println("<script>alert('Missmatch')</script>");
            }
                
        }
                %>
                <%@include file="Header.jsp" %>
                <br><br><br><br><br><br><br>               
        <form name="frmChangepassword" method="post">
            <table border="1" align="center">


                <tr>
                    <td>Current password</td>
                    <td><input type="text" name="txtcurrentpassword" placeholder="Enter current password" required="required"></td>
                </tr>
                <tr>
                    <td>New password</td>
                    <td><input type="text" name="txtnewpassword" placeholder="Enter new password" required="required"></td>
                </tr>
                <tr>
                    <td>Comfirm password</td>
                    <td><input type="text" name="txtconfirmpassword" placeholder="Enter confirm password" required="required"></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnsave" value="change">
                    </td>
                </tr>
            </table>
        </form>

                </body>
                <br><br><br><br><br><br>
                <%@include file="Footer.jsp" %>
                </html>
