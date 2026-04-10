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
        <title>Edit Profile</title>
    </head>
     <%
        
        if (request.getParameter("btnsave") != null) {
            String Name = request.getParameter("txtname");
            String Contact = request.getParameter("txtcontact");
            String Address = request.getParameter("txtaddress");
            String Email = request.getParameter("txtemail");


                String upQry = "update tbl_company set company_name='" + Name + "',company_contact='" + Contact + "',company_address='" + Address + "',company_email='" + Email + "' where company_id='" + session.getAttribute("companyid") + "'";
               
                if (connect.executeCommand(upQry)) { 
                   // response.sendRedirect("EditProfile.jsp");  

                
                
                    out.println("<script>alert('Updated')</script>");
                } 
                else 
                {
                        out.println("<script>alert('Failed')</script>");
                    
                        }
                
        }
                %>

    <body>
         <%@include file="Header.jsp" %>
        <br><br><br><br><br><br>
        <form name="frmEditProfile" method="post">
            <table border="1" align="center">
                   
    <%
                 String selcl = "select * from tbl_company where company_id='" + session.getAttribute("companyid") + "'";
                ResultSet rsc = connect.selectCommand(selcl);

                if (rsc.next()) {
    %>



                <tr>
                    <td>Name</td>
                    <td><input type="text" name="txtname" placeholder="Enter name" value="<%=rsc.getString("company_name")%>" required="required"></td>
                </tr>
                <tr>
                    <td>Contact</td>
                    <td><input type="text" name="txtcontact" placeholder="Enter contact" value="<%=rsc.getString("company_contact")%>" required="required"></td>
                </tr>
                <tr>
                    <td>Address</td>
                    <td><input type="text" name="txtaddress" placeholder="Enter address" value="<%=rsc.getString("company_address")%>" required="required"></td>
                </tr>
                <tr>
                    <td>Email</td>
                    <td><input type="text" name="txtemail" placeholder="Enter email" value="<%=rsc.getString("company_email")%>" required="required"></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnsave" value="update">
                    </td>
                </tr>
<%
                }
%>
            </table>
        </form>

                </body>
                <br><br><br>
                <%@include file="Footer.jsp" %>
                </html>
