<%-- 
    Document   : ViewRequirements
    Created on : 25 Mar, 2022, 2:14:31 PM
    Author     : HP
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
        <h1>Requirements!</h1>
        <table border="1"align="center">
            <tr>
                <th>SL.No</th>
                 <th>Requirements</th>
                <th>Action</th>
                   
               
            </tr>
            </tr>
            <%
            int i = 0;
            String selQry = "select * from tbl_requirement";
            ResultSet rs =  connect.selectCommand(selQry);
            
           
            
            while(rs.next())
            {
                i++;
                %>
                <tr>
                    <td><%=i%></td>
                
                    <td><%=rs.getString("requirement_details")%></td>
                    <td>  <a href="Reply.jsp?tid=<%=rs.getString("requirement_id")%>">Send Request</a>
                       
                              
                    
                </tr>
                <%
            }
            
            
            
            %>
    </table>
    </body>
     <br><br><br><br><br><br>
    <%@include file="Footer.jsp" %>
</html>

    