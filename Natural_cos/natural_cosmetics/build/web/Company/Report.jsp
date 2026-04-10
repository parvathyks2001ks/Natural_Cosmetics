<%-- 
    Document   : Report
    Created on : 17 Apr, 2022, 11:33:41 AM
    Author     : asanj
--%>
<%@page import="java.sql.ResultSet" %>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean>  
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Order Report</title>
        <style>
            .red{
                text-align: center;
                color: red;
            }
            .green{
                text-align: center;
                color: yellowgreen;

            }
            .orange{
                text-align: center;
                color: orange;
            }
        </style>
    </head>
    <body>
        <%@include file="Header.jsp" %>
        <br><br><br><br><br><br>
        <h1 align="center">Report</h1>
        <form method="post">
            <table align="center" cellpadding="10">
                <tr>
                    <td>From Date:
                        <input type="date" name="fdate" value="">
                    </td>

                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" value="Show Results" name="btn"> 
                    </td>
                </tr>
            </table>
            <div id="print">
                <%
                    if (request.getParameter("btn") != null) {
                %>
                <table border="1" cellpadding="10" align="center">
                    <tr>
                        <th>Sl.No</th>
                        <th>Product Name</th>
                        <th>Qty</th>
                        <th>Total Amount</th>                 
                    </tr>
                    <%
                        if (!request.getParameter("fdate").equals("")) {

                            String sel = "select * from tbl_product where  company_id='" + session.getAttribute("companyid") + "'";
                            ResultSet rs = con.selectCommand(sel);
                            int i = 0;
                            while (rs.next()) {
                                i++;
                    %>
                    <tr>
                        <td><%=i%></td>
                        <td><%=rs.getString("product_name")%></td>

                        <%
                            int qty = 0;
                            String selQry = "select sum(cart_qty) as qty from tbl_cartbody cb inner join tbl_carthead ch on ch.cart_id=cb.cart_id where product_id='" + rs.getString("product_id") + "' and booking_date='" + request.getParameter("fdate") + "'";
                            ResultSet rse = con.selectCommand(selQry);
                            if (rse.next()) {
                                if (rse.getString("qty") == null) {
                        %>

                        <td>0</td><td>0</td>
                        <%
                        } else {
                            qty = Integer.parseInt(rse.getString("qty"));
                        %>
                        <td><%=rse.getString("qty")%></td>
                        <td>
                            <%
                                out.println(qty * Integer.parseInt(rs.getString("product_rate")));
                            %>
                        </td>
                        <%
                                }

                            }

                        %>



                        <%                            }
                        %>
                    </tr>  
                    <%
                    } else {
                    %>
                    <td colspan="6" align="center" class="red">No Results....</td>
                    <%
                            }
                        }
                    %>
                </table>
            </div>
        </form>
    </body>
    <br><br><br><br><br><br>
    <%@include file="Footer.jsp" %>
</html>
