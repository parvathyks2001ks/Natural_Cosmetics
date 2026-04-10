<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="connect"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<table cellpadding="100">
     <%
                           String selQry1 = "select * from tbl_product p inner join tbl_subcategory s on s.subcat_id=p.subcat_id inner join tbl_category c on c.cat_id=s.cat_id";
             
                           
                           if(!request.getParameter("subcat").equals("")){
                               selQry1+=" and s.subcat_id='"+request.getParameter("subcat")+"'";
                           }
                           
                            if(!request.getParameter("cat").equals("")){
                               selQry1+=" and c.cat_id='"+request.getParameter("cat")+"'";
                           }
                            
                           ResultSet rsc = connect.selectCommand(selQry1);
                           int i=0;
                           while (rsc.next()) {
                               i++;
                           
    %>
    
    <td><p><img src="../Assets/Files/ProductImages/<%=rsc.getString("product_image")%>" width="80" height="80"><br>
                                        <%=rsc.getString("product_name")%><br>
                                        <%=rsc.getString("cat_name")%><br>
                                        <%=rsc.getString("subcat_name")%><br>
                                        <%=rsc.getString("product_description")%><br>
                                        <%=rsc.getString("product_rate")%>
                                        <br>
                                <a href="ViewGallery.jsp?pgid=<%=rsc.getString("product_id")%>">Gallery</a>
                                <br>
                                <%
                                    String stock = "select sum(productstock_qty) as stock from tbl_productstock where product_id = '" + rsc.getString("product_id") + "'";
                                    ResultSet rsST = connect.selectCommand(stock);
                                    rsST.next();
                                    if (rsST.getString("stock") != null) {
                                        int stocks = Integer.parseInt(rsST.getString("stock"));
                                        if (stocks > 0) {
                                %>
                                <a href="javascript:void(0)" onclick="addCart('<%=rsc.getString("product_id")%>')" class="btn btn-success btn-block">Add to Cart</a>
                                <%
                                } else if (stocks == 0) {
                                %>
                                <a href="javascript:void(0)" class="btn btn-danger btn-block">Out of Stock</a>
                                <%
                                    }
                                } else {
                                %>
                                <a href="javascript:void(0)" class="btn btn-warning btn-block">Stock Not Found</a>
                                <%
                                    }
                                %>
                                  </p>                                                                  
                        </td>

                        <%
                            if (i == 4) {
                        %>
                    </tr>
                    <tr>
                        <%
                                i=0;
                                }
                            }

                        %>
                    </tr>

                        </table>
