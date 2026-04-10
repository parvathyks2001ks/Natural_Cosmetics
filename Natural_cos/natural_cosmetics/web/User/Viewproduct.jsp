<%-- 
    Document   : Myprofile
    Created on : 7 Feb, 2022, 12:12:55 AM
    Author     : 91907
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="connect"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View product</title>
         <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

        <!-- jQuery library -->
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>

        <!-- Popper JS -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>

        <!-- Latest compiled JavaScript -->
        <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
        <style>
            .custom-alert-box{
                width: 20%;
                height: 10%;
                position: fixed;
                bottom: 0;
                right: 0;
                left: auto;
            }

            .success {
                color: #3c763d;
                background-color: #dff0d8;
                border-color: #d6e9c6;
                display: none;
            }

            .failure {
                color: #a94442;
                background-color: #f2dede;
                border-color: #ebccd1;
                display: none;
            }

            .warning {
                color: #8a6d3b;
                background-color: #fcf8e3;
                border-color: #faebcc;
                display: none;
            }
        </style>
    </head>
    <body>
        <%@include file="Header.jsp" %>
                <br><br><br><br><br><br><br> 
        <a href="Homepage.jsp">Back</a>
        <div class="custom-alert-box">
            <div class="alert-box success">Successful Added to Cart !!!</div>
            <div class="alert-box failure">Failed to Add Cart !!!</div>
            <div class="alert-box warning">Already Added to Cart !!!</div>
        </div>
        <form method="post">
            <table align="center" cellapdding="10" align="center">

                
                    <td>Category</td>
                    <td>
                        <select name="ddlcat"  id="ddlcat"onchange="getCategory(this.value)">
                            <option value="">---Select---</option>
                            <%
                                String selQury = "select * from tbl_category";
                                ResultSet rs1 = connect.selectCommand(selQury);

                                while (rs1.next()) {

                            %>
                            <option value="<%=rs1.getString("cat_id")%>"><%=rs1.getString("cat_name")%></option>
                            <%
                                }
                            %>
                        </select>       &ensp;&ensp;&ensp;&ensp;
    &ensp;&ensp;&ensp;&ensp;
                    </td>
                
                &ensp;&ensp;&ensp;&ensp;
    &ensp;&ensp;&ensp;&ensp;


                <td>Subcategory</td>
                <td>
                    <select id="ddlsubcat" name="ddlsubcat" onchange="getData()">
                        <option value="">---Select---</option> 
                    </select>
                </td>
                </tr>

            </table>

               
                    <div id="search">
                        <table cellpadding="100">
                            <tr>
                                <%
                                
                                
                                    String selQry1 = "select * from tbl_product p inner join tbl_subcategory s on s.subcat_id=p.subcat_id inner join tbl_category c on c.cat_id=s.cat_id inner join tbl_company co on co.company_id=p.company_id";
                                    ResultSet rsc = connect.selectCommand(selQry1);
                                    int i = 0;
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
                                <%
                                    String selc="select * from tbl_requirement where company_id="+rsc.getString("company_id")+"'";
                                ResultSet rse = connect.selectCommand(selc);
                                if(rse.next())
                                {
                                %>
                                 <td> <a href=" ViewRequirement.jsp?cid=<%=rsc.getString("company_id")%>">View Company Material Requirement</a>
                                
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
                    </div>
                            
                            </form>

                        
                            <script src="../Assets/JQuery/jQuery.js"></script>

                            <script>
                            function getCategory(did)
                            {

                                $.ajax({url: "../Assets/AjaxPages/AjaxCategory.jsp?did=" + did,
                                    success: function(result) {

                                        $("#ddlsubcat").html(result);
                                        getData()
                                    }});
                            }
                             function getData()
                            {
                                var subcat = document.getElementById("ddlsubcat").value;
                                var cat = document.getElementById("ddlcat").value;
                                  // alert(subcat);
                                   //alert(cat);
                                $.ajax({url: "../Assets/AjaxPages/AjaxData.jsp?subcat=" + subcat + "&cat=" + cat,
                                    success: function(result) {

                                        $("#search").html(result);
                                    }});
                            }
                             function addCart(id)
                                    {
                                        $.ajax({
                                            url: "../Assets/AjaxPages/Ajaxaddcart.jsp?id=" + id,
                                            success: function(response) {
                                                if (response.trim() === "Added to Cart")
                                                {
                                                    $("div.success").fadeIn(300).delay(1500).fadeOut(400);
                                                }
                                                else if (response.trim() === "Already Added to Cart")
                                                {
                                                    $("div.warning").fadeIn(300).delay(1500).fadeOut(400);
                                                }
                                                else
                                                {
                                                    $("div.failure").fadeIn(300).delay(1500).fadeOut(400);
                                                }
                                            }
                                        });
                                    }
                           
                            </script>
    </body>
     <br><br><br><br><br><br>
    <%@include file="Footer.jsp" %>
                            </html>
