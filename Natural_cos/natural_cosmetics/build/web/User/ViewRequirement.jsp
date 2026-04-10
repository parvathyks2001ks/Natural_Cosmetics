<%-- 
    Document   : ViewRequirement
    Created on : 4 Apr, 2022, 12:00:13 PM
    Author     : 91907
--%>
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
         <%@include file="Header.jsp" %>
        <br><br><br><br><br><br><br><br>   
         <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
            <tr>
                <th>SI.No</th>
                <th>Details</th>
                <th>Required Date</th>
                <th>Action</th>
            </tr>  
            <%
                int i = 0;
                String selQry = "select * from tbl_requirement";
                ResultSet rs = connect.selectCommand(selQry);
                while(rs.next())
                {
                    i++;
                    %>
                     <tr>
                        <td><%=i%></td>
                        <td><%=rs.getString("requirement_details")%></td>
                         <td><%=rs.getString("requirement_date")%></td>                       
                         <td><a href="SendRequest.jsp?eid=<%=rs.getString("requirement_id")%>">Send Request</a></td>
                    </tr>
                      <%
                }
               
                %>
         </table>            
    </body>
    <br><br><br><br><br>
    <%@include file="Footer.jsp" %>
    
</html>
