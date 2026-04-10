<%-- 
    Document   : District.jsp
    Created on : 14 Jan, 2022, 12:04:43 AM
    Author     : 91907
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="connect"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
          
    <head>
       
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login</title>
    </head>
     <%@include file="Header.jsp" %>
    <%
        if(request.getParameter("btnLogin")!=null){
        String selc="select * from tbl_user where user_email='"+request.getParameter("txtusername")+"' and user_password='"+request.getParameter("txtpassword")+"'";
        ResultSet rs=connect.selectCommand(selc);
        
 
        String selcl="select * from tbl_company where company_email='"+request.getParameter("txtusername")+"' and company_password='"+request.getParameter("txtpassword")+"' and company_status=1";
        ResultSet rsc=connect.selectCommand(selcl);
        
        
        String selclt="select * from tbl_admin where admin_username='"+request.getParameter("txtusername")+"' and admin_password='"+request.getParameter("txtpassword")+"'";
        ResultSet rscc=connect.selectCommand(selclt);
        
        
        
        if(rs.next()){
            session.setAttribute("userid", rs.getString("user_id"));
            session.setAttribute("username", rs.getString("user_name"));
            response.sendRedirect("../User/Homepage.jsp");
        }
        else if(rsc.next()){
            session.setAttribute("companyid", rsc.getString("company_id"));
            session.setAttribute("companyname", rsc.getString("company_name"));
            response.sendRedirect("../Company/HomePage.jsp");
            
        }
        else if(rscc.next()){
            session.setAttribute("admin_id", rscc.getString("admin_id"));
            session.setAttribute("adminname", rscc.getString("admin_username"));
            response.sendRedirect("../Admin/AdminHome.jsp");
            
        }
        

    }
     
        %>
    
        <body style="background-color: white">
            <br><br><br><br><br><br><br>
            <div align="center">
        <form name="frmLogin" method="post">
            <table align="center" cellpadding="10" cellspacing="10">
                <tr>
                    <td>Username</td>
                    <td><input type="text" name="txtusername" placeholder="Enter username" required="required" autocomplete="off" autofocus="autofocus"></td>
                </tr>
                <tr>
                    <td>Password</td>
                    <td><input type="password" name="txtpassword" placeholder="Enter password" required="required"></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnLogin" value="login">
                    </td>
                    
                </tr>
                
                <tr>
                    <td colspan="2" align="center">
                        <a href="Company.jsp">NewCompany</a>
                        <a href="User.jsp">NewUser</a>
                    </td>
                </tr>
            </table>
        </form>
            </div>
            <br><br><br><br><br><br>
         <%@include file="Footer.jsp" %>
    </body>
   
</html>
