<%-- 
    Document   : Newuser
    Created on : 1 Feb, 2022, 10:40:49 PM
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
        <title>View Complaints</title>
        <%@include file="Head.jsp" %>
    </head>
    
    <body>
        <h1 align="center">User Complaints</h1>
        <table border="1" align="center" cellpadding="10">
                            
             <tr>
                <th>SI.No</th>
                <th>Complaints</th>
                <th>Content</th>
                <th>Action</th>
            </tr>
            
           <br><br>
        
            <%
                int i = 0;
                String selQry1 = "select * from tbl_complaint c inner join tbl_complainttype ct on ct.complainttype_id=c.complainttype_id inner join tbl_user u on c.user_id=u.user_id";
               // out.println(selQry1);
                ResultSet rsc = connect.selectCommand(selQry1);
                while(rsc.next())
                {
                    i++;
                    %>
                    <tr>
                        <td><%=i%></td>
                        <td><%=rsc.getString("complainttype_name")%></td>
                        <td><%=rsc.getString("complaint_content")%></td>
                        <td> <a href="Reply.jsp?did=<%=rsc.getString("complaint_id")%>">Reply</a>
                    </tr>
      
              <%
                }
                  %>
                    </table>  
                  <br><br>
                  <h1 align="center">Company Complaints</h1>
                  <table  border="1" align="center" cellpadding="10">
            <tr>
                <th>SI.No</th>
                <th>Complaints</th>
                <th>Content</th>
                <th>Action</th>
            </tr>
            <br><br>
        
            <%
                int j = 0;
                String selQry = "select * from tbl_complaint c inner join tbl_complainttype ct on ct.complainttype_id=c.complainttype_id inner join tbl_company co on c.company_id=co.company_id";
               // out.println(selQry1);
                ResultSet rs = connect.selectCommand(selQry);
                while(rs.next())
                {
                    j++;
                    %>
                    <tr>
                        <td><%=j%></td>
                        <td><%=rs.getString("complainttype_name")%></td>
                        <td><%=rs.getString("complaint_content")%></td>
                        <td> <a href="Reply.jsp?did=<%=rs.getString("complaint_id")%>">Reply</a></td>
                    </tr> 
              <%
                }
                  %>
        </table>
         <%@include file="Foot.jsp" %>
    </body>
</html>
