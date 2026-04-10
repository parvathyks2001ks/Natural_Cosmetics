<%-- 
    Document   : ViewComplaint
    Created on : Mar 6, 2022, 10:46:50 PM
    Author     : LENOVO
--%>

<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass"  id="con"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Reply</title>
    </head>
    <body>
       
        
        
        <h1><center>View Reply!</center></h1>
        <form name="frmComplaint" method="post">
         
            <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
                <tr>
                    <th>SL No.</th>
                    <th>Description</th>
                
                </tr>
                <%
        String selc1 = "select * from tbl_complaint c inner join tbl_user u on u.user_id=c.user_id where complaint_status='0' order by complaint_date reply";
        ResultSet rsc = con.selectCommand(selc1);
        int i=0;
        while(rsc.next())
        {
            i++;
            %>
            <tr>
                <td><%=i%></td>
             
               
                
                <td><%=rsc.getString("complaint_reply")%></td>
             <td> <a href="ViewReply.jsp?did=<%=rsc.getString("complaint_id")%>">Reply</a></td>
               
                <% 

        }
        %>
            </table>
            </form>
        
            
    </body>
</html>
