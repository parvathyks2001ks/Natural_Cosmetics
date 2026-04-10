<%-- 
    Document   : Newuser
    Created on : 1 Feb, 2022, 10:40:49 PM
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
        <title>Product</title>
    </head>
    <body>
         <%@include file="Header.jsp" %>
        <br><br><br><br><br><br>
        <form method="post" enctype="multipart/form-data" action="../Assets/ActionPages/ProductUploadAction.jsp">
            <table border="1" align="center">
                <tr>
                    <td>Product Name</td>
                    <td><input type="text" name="txtname" placeholder="Enter product name" required="required"></td>
                </tr>
                 <tr>
                <td>Category</td>
                    <td>
                        <select name="ddlcat" onchange="getCategory(this.value)">
                            <option>Select</option>
                            <%                       
                                String selQury = "select * from tbl_category";
                                ResultSet rs1 = connect.selectCommand(selQury);

                                while (rs1.next()) {

                            %>
                            <option value="<%=rs1.getString("cat_id")%>"><%=rs1.getString("cat_name")%></option>
                            <%}%>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Subcategory</td>
                    <td>
                        <select id="ddlsubcat" name="ddlsubcat">
                            <option>Select</option> 
                        </select>
                </tr>
               
                <tr>
                    <td>Description</td>
                    <td><input type="text" name="txtdescription" placeholder="Enter description" required="required"></td>
                </tr>
                <tr>
                    <td>Image</td>
                    <td><input type="file" name="txtimage" placeholder="Add a Image" required="required"></td>
                </tr>
                 <tr>
                    <td>Video</td>
                    <td><input type="file" name="txtvideo" placeholder="Add a Video" required="required"></td>
                </tr>
               
                    <td>Rate</td>
                    <td><input type="text" name="txtrate" placeholder="Enter rate" required="required"></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnsave" value="save">
                        <input type="reset" name="btnsave" value="cancel">
                    </td>

                </tr>
                <script src="../Assets/JQuery/jQuery.js"></script>

                <script>

                    function getCategory(did)
                    {

                        $.ajax({url: "../Assets/AjaxPages/AjaxCategory.jsp?did=" + did,
                            success: function(result) {

                                $("#ddlsubcat").html(result);
                            }});
                    }
                </script>
            </table>
        </form>
                </body>
                <br><br><br><br><br>
                <%@include file="Footer.jsp" %>
                </html>
