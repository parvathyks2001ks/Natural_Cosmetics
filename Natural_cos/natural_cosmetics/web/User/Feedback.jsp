<%-- 
    Document   : complaint
    Created on : Mar 6, 2022, 10:27:18 PM
    Author     : LENOVO
--%>
<%@include file="SessionValidator.jsp" %>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass"  id="con"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>FeedBack</title>
    </head>
    <body>
        <%
        if (request.getParameter("btnsave")!= null) 
        {
        String insQry="insert into tbl_feedback(feedback_description,user_id,feedback_date)values('"+request.getParameter("txtfeedback")+"','"+session.getAttribute("userid")+"',curdate())";
        out.println();
        if(con.executeCommand(insQry))
        {
            out.println("<script>alert('Sent')</script>");
        }
        else{
          out.println("<script>alert('Failed')</script>");  
        }
        }
            %>
                <%@include file="Header.jsp" %>
                <br><br><br><br><br><br><br>    
        <form name="frmFeedback" method="post">
        
            <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
                <tr>
                    
                        <td>Feedback</td>
                    <td><input type="text" name="txtfeedback" placeholder="Enter your feedback" required="required"></td>
                </tr>
                
                <tr>
                    <td colspan="2" align="center">
                            <input type="submit" name="btnsave" value="Send">
                             <input type="reset" name="btncancel" value="Cancel">
                        </td>
                 </tr>
                 
            </table>
        </form>
    </body>
    <br><br><br><br><br><br>
    <%@include file="Footer.jsp" %>
</html>
