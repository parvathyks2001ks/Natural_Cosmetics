<%-- 
    Document   : Myprofile
    Created on : 7 Feb, 2022, 12:12:55 AM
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
        <title>My Profile</title>
    </head>
    <body>
        <%

            String selcl = "select * from tbl_company where company_id='" + session.getAttribute("companyid") + "'";
            ResultSet rsc = connect.selectCommand(selcl);

            if (rsc.next()) {


        %>
         <%@include file="Header.jsp" %>
        <br><br><br><br><br><br>
        <form name="frmMyProfile" method="post">
            <table align="center">
                <tr>
                  
                    <td colspan="2" align="center"><img src="../Assets/Files/CompanyImages/<%=rsc.getString("company_logo")%>" width="120" height="120"></td>
                </tr>
                <tr>
                   
                    <td><%=rsc.getString("company_name")%></td>
                </tr>
                <tr>
                    
                    <td><%=rsc.getString("company_contact")%></td>
                </tr>
                <tr>
                    
                    <td><%=rsc.getString("company_address")%></td>
                </tr>
                <tr>
                    
                    <td><%=rsc.getString("company_email")%></td>
                </tr>
 <%
                }
 %>
            </table>
        </form>
    </body>
    <br><br><br><br><br>
                <%@include file="Footer.jsp" %>
</html>
