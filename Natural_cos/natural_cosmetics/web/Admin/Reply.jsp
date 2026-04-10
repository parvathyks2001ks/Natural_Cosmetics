<%--
    Document   : Reply
    Created on : 17 Mar, 2022, 3:01:48 AM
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
        <title>Reply</title>
        <%@include file="Head.jsp" %>
    </head>
     <%
        if(request.getParameter("btnsave")!=null)
        {
          String upQry = "update tbl_complaint set complaint_reply='"+request.getParameter("txtreply")+"',complaint_status=1 where complaint_id='"+request.getParameter("did")+"'";
                if (connect.executeCommand(upQry))  
                {
                    out.println("<script>alert('Sent')</script>");
                }
                else {
                    out.println("<script>alert('Failed')</script>");
                }
                
            }
        %>
        <body>
        <form name="frmReply" method="post">
            <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
                <tr>
                    <td>Reply</td>
                    <td><textarea type="text" name="txtreply" placeholder="Enter reply" required="required"></textarea></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnsave" value="send reply">
                        <input type="reset" name="btnsave" value="cancel">
                    </td>
                    
                </tr>
            </table>
             <%@include file="Foot.jsp" %>
    </body>
</html>
