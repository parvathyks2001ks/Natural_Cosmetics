<%-- 
    Document   : Newuser
    Created on : 1 Feb, 2022, 10:40:49 PM
    Author     : 91907
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="connect"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Company</title>
    </head>
    <body>
        <%@include file="Header.jsp" %>
        <br><br><br><br><br><br>
        <form method="post" enctype="multipart/form-data" action="../Assets/ActionPages/UploadAction.jsp">
            <div align="center">
            <table border="1" align="center">
                <tr>
                    <td>Name</td>
                    <td><input type="text" name="txtname" placeholder="Enter name" required="required" autocomplete="off" autofocus="autofocus"></td>
                </tr>
                <tr>
                    <td>Address</td>
                    <td><textarea name="txtaddress" placeholder="Enter address" required="required" autocomplete="off" autofocus="autofocus"></textarea></td>
                </tr>
                <tr>
                    <td>Contact</td>
                    <td><input type="text" pattern="[6789][0-9]{9}" name="txtcontact" placeholder="Enter your contact" required="required" autocomplete="off" autofocus="autofocus"></td>
                </tr>
                <tr>
                    <td>Email</td>
                    <td><input type="text" name="txtemail" placeholder="Enter your email" required="required"></td>
                </tr>
                <tr>
                    <td>District</td>
                    <td>
                        <select name="ddldistrict" onchange="getPlace(this.value)">
                            <option>Select</option>
                            <%                       
                                String selQry = "select * from tbl_district";
                                ResultSet rs = connect.selectCommand(selQry);

                                while (rs.next()) {

                            %>
                            <option value="<%=rs.getString("district_id")%>"><%=rs.getString("district_name")%></option>
                            <%}%>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Place</td>
                    <td>
                        <select id="ddlplace" name="ddlplace">
                            <option>Select</option> 
                        </select>
                </tr>
                <tr>
                    <td>License</td>
                    <td><input type="file" name="txtlicense" placeholder="Add a License" required="required"></td>
                </tr>
                <tr>
                    <td>Proof</td>
                    <td><input type="file" name="txtproof" placeholder="Add a Proof" required="required"></td>
                </tr>
                <tr>
                    <td>Logo</td>
                    <td><input type="file" name="txtlogo" placeholder="Add a Logo" required="required"></td>
                </tr>                
                <tr>
                    <td>Password</td>
                    <td><input type="password" name="txtpassword" placeholder="Enter your password" required="required" autocomplete="off" autofocus="autofocus"></td>
                </tr>
                <tr>
                    <td>Confirm Password</td>
                    <td><input type="password" name="txtconfirmpassword" placeholder="Enter your confirmpassword" required="required" autocomplete="off" autofocus="autofocus"></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnsave" value="save">
                        <input type="reset" name="btnsave" value="cancel">
                    </td>

                </tr>
                <script src="../Assets/JQuery/jQuery.js"></script>

                <script>

                    function getPlace(did)
                    {

                        $.ajax({url: "../Assets/AjaxPages/AjaxPlace.jsp?did=" + did,
                            success: function(result) {

                                $("#ddlplace").html(result);
                            }});
                    }
                </script>               
            </table>
            </div>
        </form>
                </body>
                <br><br><br>
                <%@include file="Footer.jsp" %>
                </html>
