<%-- 
    Document   : Gallery
    Created on : 21 Feb, 2022, 2:15:16 PM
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
        <title>Gallery</title>
    </head>
     <%
        if(request.getParameter("eid")!=null)
        {
            String id=request.getParameter("eid");
            session.setAttribute("pid", id);
        }
        %>
   
    
    <body>
        <%@include file="Header.jsp" %>
        <br><br><br><br><br><br> 
        <form name="frmGallery" method="post" enctype="multipart/form-data" action="../Assets/ActionPages/GalleryUploadAction.jsp">
            <table border="1" align="center">
                <tr>
                    <td>Images</td>
                    <td><input type="file" name="txtimages" placeholder="Enter images" required="required"></td>
                </tr>
                <tr>
                    <td>Video</td>
                    <td><input type="file" name="txtvideo" placeholder="Enter video" required="required"></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnsave" value="save">
                        <input type="reset" name="btnsave" value="cancel">
                    </td>
                    
                </tr>
            </table>
       </form>
    </body>
    <br><br><br><br><br>
                <%@include file="Footer.jsp" %>
</html>
