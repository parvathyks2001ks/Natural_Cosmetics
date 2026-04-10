<%--   
    Document   : MyOrders
    Created on : 6 Mar, 2022, 11:28:36 PM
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
        <title>My Orders</title>
        <style>
            .green{
                background-color: green;
                //text-emphasis-color: green;
            }
            .red{
                background-color: red;
            }
        </style>
    </head>
    <body>

        <%@include file="Header.jsp" %>
        <br><br><br><br><br><br><br><br>

        <form method="post">
            <table border="1" align="center" cellpadding="10">
                <tr>
                    <td>Reason</td>
                    <td><input type="text" name="txt_reason"><input type="hidden" name="txt_hidden" value="<%=request.getParameter("cid")%>"></td>
                    <td><input type="submit" name="btn_save" value="Submit"></td>               
                </tr>
            </table>
        </form>

        <%                if (request.getParameter("btn_save") != null) {
                String up = "update tbl_cartbody set cart_reason='" + request.getParameter("txt_reason") + "',cart_status=3 where cartbody_id='" + request.getParameter("txt_hidden") + "'";
                connect.executeCommand(up);
                response.sendRedirect("MyOrders.jsp");
            }
        %>


    </table>
</body>
<br><br><br><br><br><br>
<%@include file="Footer.jsp" %>
</html>

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
    </body>
</html>
