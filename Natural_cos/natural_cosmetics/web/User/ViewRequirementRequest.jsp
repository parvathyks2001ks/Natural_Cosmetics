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
        <br><br><br><br><br><br>
        <table border="1"align="center">
            <tr>
                <th>SL.No</th>
                <th>Company</th>
                <th>Requirement</th>
                <th>Request</th>
                <th>Date</th>
                <th>Status</th>
                
            </tr>
            <%
                int i = 0;
                String selQry = "select * from tbl_request req inner join tbl_requirement requ on requ.requirement_id=req.requirement_id inner join tbl_company c on c.company_id=requ.company_id where user_id='" + session.getAttribute("userid") + "'";
                ResultSet rs = connect.selectCommand(selQry);
                while (rs.next()) {
                    i++;
            %>
            <tr>
                <td><%=i%></td>
                <td><%=rs.getString("company_name")%></td>
                <td><%=rs.getString("requirement_details")%></td>
                <td><%=rs.getString("request_content")%></td>
                <td><%=rs.getString("request_date")%></td>
                <td><%
                
                if(rs.getString("request_status").equals("0"))
                {
                    out.println("Pending");
                }
                else if(rs.getString("request_status").equals("1"))
                {
                    out.println("Accepted");
                }
                else if(rs.getString("request_status").equals("2"))
                {
                    out.println("Rejected");
                }
                
                %></td>

                
            </tr>
            <%
                }
            %>
        </table> 
    </body>
    <br><br><br><br><br>
    <%@include file="Footer.jsp" %>
</html>