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
        <title>View Product</title>
    </head>
    <%
     if(request.getParameter("did")!=null){
            String del="delete from tbl_product where product_id='"+request.getParameter("did")+"'";
            connect.executeCommand(del);
            response.sendRedirect("ViewProduct.jsp");
        }
        %>
    
    <body>
        <%@include file="Header.jsp" %>
        <br><br><br><br><br><br>
        <table border="1" align="center" cellpadding="10">
                            
            <tr>
                <th>SI.No</th>
                <th>Name</th>
                <th>Category</th>
                <th>Subcategory</th>
                <th>Description</th>
                <th>Image</th>
                <th>Video</th>
                <th>Rate</th>
                <th>Action</th>
            </tr>
            
            <%
                int i = 0;
                String selQry = "select * from tbl_product p inner join tbl_subcategory s on p.subcat_id=s.subcat_id inner join tbl_category c on s.cat_id=c.cat_id where p.company_id='"+session.getAttribute("companyid")+"'";
                ResultSet rs = connect.selectCommand(selQry);
                while(rs.next())
                {
                    i++;
                    %>
                    <tr>
                        <td><%=i%></td>
                        <td><%=rs.getString("product_name")%></td>
                        <td><%=rs.getString("cat_name")%></td>
                        <td><%=rs.getString("subcat_name")%></td>
                        <td><%=rs.getString("product_description")%></td>
                        <td><img src="../Assets/Files/ProductImages/<%=rs.getString("product_image")%>" width="80" height="80"></td>
                        <td><video controls width="120" height="120"><source src="../Assets/Files/ProductVideo/<%=rs.getString("product_video")%>" type="video/mp4" ></video></td>
                        <td><%=rs.getString("product_rate")%></td>
                        <td> <a href="ViewProduct.jsp?did=<%=rs.getString("Product_id")%>"><img src="../Icons/Images/delete.jpg" width="20"></a>
                            <a href="ProductStock.jsp?eid=<%=rs.getString("Product_id")%>">Add Stock</a>
                        <a href="Gallery.jsp?eid=<%=rs.getString("Product_id")%>">Add Gallery</a></td>
                        
                    </tr>
                    <%
                
}
                %>
        </table>
        
                </body>
                 <br><br><br><br><br>
                <%@include file="Footer.jsp" %>
                </html>
