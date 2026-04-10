<%-- 
    Document   : ViewGallery
    Created on : 6 Mar, 2022, 11:00:55 PM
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
    </head>
    <body>
        <table>
            <tr>
                <%
                    String sel="select * from tbl_productgallery where product_id='"+request.getParameter("pgid")+"'";
                    ResultSet rs=connect.selectCommand(sel);
                    int i=0;
                    while(rs.next()){
                        i++;
                        %>
                        <td>
                            <img src="../Assets/Files/ProductImages/<%=rs.getString("productgallery_file")%>" width="120" height="120"/>
                        </td>
                        <td><video controls width="120" height="120"><source src="../Assets/Files/ProductImages/<%=rs.getString("product_video")%>" type="video/mp4" ></video></td>

                        <%
                        if(i==4){
                            out.println("</tr>");
                            i=0;
                            out.println("<tr>");
                        }
                    }
                %>
        
        </table>
    </body>
</html>
