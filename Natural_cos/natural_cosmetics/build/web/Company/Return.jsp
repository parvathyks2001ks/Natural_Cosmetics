<%-- 
    Document   : ViewUserOrders
    Created on : 16 Mar, 2022, 10:58:49 PM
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
        <br><br><br><br><br><br>
        <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
            <tr>
                <th>SI.No</th>
                <th>Product Name</th>
                <th>Desc</th>
                <th>Reason</th>
                <th>Action</th>


            </tr>
            <%
                int i = 0;
                String sel = "select * from tbl_cartbody cb inner join tbl_product p on p.product_id=cb.product_id where cart_status=3 and company_id='" + session.getAttribute("companyid") + "'";
                ResultSet rsc = connect.selectCommand(sel);

                while (rsc.next()) {
                    i++;

            %>
            <tr>
                <td><%=i%></td>

                <td><%=rsc.getString("product_name")%></td>
                <td><%=rsc.getString("product_description")%></td>
                <td><%=rsc.getString("cart_reason")%></td>
                <td><a href="Return.jsp?id=<%=rsc.getString("cartbody_id")%>">Pickup</a></td>


            </tr>
            <%
                }
                if (request.getParameter("id") != null) {
                    String up = "update tbl_cartbody set cart_status=4 where cartbody_id='" + request.getParameter("id") + "'";
                    connect.executeCommand(up);
                    response.sendRedirect("Return.jsp");
                }


            %>


        </table>
    </form 
</body>
<br><br><br><br><br>
<%@include file="Footer.jsp" %>
</html>

