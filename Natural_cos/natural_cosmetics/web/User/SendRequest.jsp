<%-- 
    Document   : SendRequest
    Created on : 14 Apr, 2022, 4:04:27 PM
    Author     : 91907
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="connect"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Send Request</title>
    </head>
    <body>
        <%
            if(request.getParameter("btnsave")!=null){
                String ins="insert into tbl_request(requirement_id,request_date,user_id,request_content)values('"+request.getParameter("eid")+"',curdate(),'"+session.getAttribute("userid")+"','"+request.getParameter("txt_content")+"')";
                connect.executeCommand(ins);
                %>
                <script>alert('Request Send SucessFully')</script>
                <%
                
            }
        %>
        <%@include file="Header.jsp" %>
        <br><br><br><br><br><br>
        <form method="post">
            <table border="1" cellpadding="10" align="center">
                <%
                        String sel="select * from tbl_requirement where requirement_id='"+request.getParameter("eid")+"'";
                        ResultSet rs=connect.selectCommand(sel);
                        rs.next();
                        
                    %>
                <tr>
                    <td>Requirement Details</td>
                    <td><%=rs.getString("requirement_details")%></td>
                    
                </tr>
                 <tr>
                    <td>Requirement Date</td>
                    <td><%=rs.getString("requirement_date")%></td>
                    
                </tr>
                <tr>
                    <td colspan="2"><textarea name="txt_content"></textarea></td>
                </tr>
                <tr>
                    <td colspan="2" align="center"><input type="submit" name="btnsave" value="Send"></td>
                </tr>
                
            </table>
        </form>
    </body>
    <br><br><br><br><br>
    <%@include file="Footer.jsp" %>
</html>
