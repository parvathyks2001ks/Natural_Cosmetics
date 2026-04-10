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
        <%             int qty, qt, qtw = 0;
            String id = "";
            if (request.getParameter("did") != null) {
                id = request.getParameter("id");
                qty = Integer.parseInt(request.getParameter("qty"));

                String sel5 = "select * from tbl_productstock where product_id='" + id + "'";
                ResultSet rs5 = connect.selectCommand(sel5);
                while (rs5.next()) {
                    qt = Integer.parseInt(rs5.getString("productstock_qty"));
                    qtw = qt + qty;
                }
                String up = "update tbl_productstock='" + qtw + "' where product_id='" + id + "'";
                connect.executeCommand(up);
                String del = "delete from tbl_cartbody where cartbody_id='" + request.getParameter("did") + "'";
                connect.executeCommand(del);

            }
        %>
        <%@include file="Header.jsp" %>
        <br><br><br><br><br><br><br><br>
        <%
            if (request.getParameter("cid") != null) {
        %>
        <form>
            <table border="1" align="center" cellpadding="10">
                <tr>
                    <td>Reason</td>
                    <td><input type="text" name="txt_reason"></td>
                    <td><input type="submit" name="btn_save" value="Submit"></td>               
                </tr>
            </table>
        </form>
        <%
            }

        %>
        <table border="1" align="center" cellpadding="10">

            <tr>
                <th>SI.No</th>
                <th>Name</th>
                <th>Category</th>
                <th>Subcategory</th>
                <th>Description</th>
                <th>Image</th>
                <th>Rate</th>
                <th>Booking Date</th>
                <th>Payment Status</th>
                <th >Action</th>
            </tr>

            <%                String selQry1 = "select * from tbl_carthead b inner join tbl_cartbody c on c.cart_id=b.cart_id inner join tbl_product p on p.product_id=c.product_id inner join tbl_subcategory s on p.subcat_id=s.subcat_id inner join tbl_category ct on s.cat_id=ct.cat_id where b.user_id='" + session.getAttribute("userid") + "' and b.booking_status='1'";
                ResultSet rs = connect.selectCommand(selQry1);
                int i = 0;
                while (rs.next()) {
                    i++;
            %>
            <tr>
                <td><%=i%></td>
                <td><%=rs.getString("product_name")%></td>
                <td><%=rs.getString("cat_name")%></td>
                <td><%=rs.getString("subcat_name")%></td>
                <td><%=rs.getString("product_description")%></td>
                <td><img src="../Assets/Files/ProductImages/<%=rs.getString("product_image")%>" width="80" height="80"></td>
                <td><%=rs.getString("product_rate")%></td>
                <td><%=rs.getString("booking_date")%></td>
                <%
                    if (rs.getString("payment_status").equals("1")) {
                %>
                <td class="green"> <div>Payment Completed</div></td>
                <%
                } else {
                %>
                <td class="red"><a href="Payment.jsp?cid=<%=rs.getString("cart_id")%>">Pay Now</a></td>
                <%
                    }
                    if (rs.getString("cart_status").equals("4")) {
                        out.println("<td>Returned</td>");
                    } else {
                %>
                <td> <a href="MyOrders.jsp?did=<%=rs.getString("cartbody_id")%>&qty=<%=rs.getString("cart_qty")%>&id=<%=rs.getString("Product_id")%>">Cancel</a>
                    <a href="Bill.jsp?bid=<%=rs.getString("cart_id")%>">Bill</a> 
                    <a href="Return.jsp?cid=<%=rs.getString("cartbody_id")%>">Return</a>
                <td>
                    <%
                        }
                    %>

            </tr>
            <%
                }
                if (request.getParameter("btn_save") != null) {
                    String up = "update tbl_cartbody set cart_reason='"+request.getParameter("txt_reason")+"',cart_status=3 where cartbody_id='" + request.getParameter("cid") + "'";
                    connect.executeCommand(up);
                    response.sendRedirect("MyOrders.jsp");
                }
            %>


        </table>
    </body>
    <br><br><br><br><br><br>
    <%@include file="Footer.jsp" %>
</html>
