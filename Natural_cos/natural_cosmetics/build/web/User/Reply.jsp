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
     <%
    
        if(request.getParameter("btn_save")!=null)
        {
            String id = request.getParameter("txt_id");
            String content = request.getParameter("txt_content");
            
            String ins = "insert into tbl_request(requirement_id,user_id,request_date,request_content)"
                    + "values('"+id+"','"+session.getAttribute("userid")+"',curdate(),'"+content+"')";
            if(connect.executeCommand(ins))
            {
                %> 
      <script type="text/javascript">
            alert("Sended Successfully..");
            setTimeout(function(){window.location.href='ViewRequirementRequest.jsp'},100);
        </script>
     <%
            }
        }
    
    
    %>
    <body>
        <h1>Request</h1>
        <form method="post">
            <table border="1"align="center">
            <tr>
                <td>Content</td>
                <td>
                    <input type="hidden" name="txt_id" value="<%=request.getParameter("tid")%>"/>
                    <textarea name="txt_content"></textarea>
                </td>
            </tr>
            <tr>
                <td colspan="2" align="center">
                    <input type="submit" name="btn_save" value="Send">
                </td>
            </tr>
        </table>
        </form>
    </body>
</html>
