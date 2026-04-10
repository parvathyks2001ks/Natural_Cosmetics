<%-- 
    Document   : ProductStock
    Created on : 21 Feb, 2022, 12:40:33 PM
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
        <title>JSP Page</title>
    </head>
     <%
        if(request.getParameter("btnsave")!=null)
        {
            String stock="select * from tbl_productstock where product_id='"+request.getParameter("eid")+"'";
            ResultSet rsc=connect.selectCommand(stock);
            if(rsc.next())
            {  
                int sum=Integer.parseInt(rsc.getString("productstock_qty"))+Integer.parseInt(request.getParameter("txtproductstock"));
                String upQry = "update tbl_productstock set productstock_qty='" + sum +"' where product_id='"+request.getParameter("eid")+"'";
                
                if (connect.executeCommand(upQry))  {
                response.sendRedirect("ProductStock.jsp");
                
                } else {
                    out.println(upQry);
                }
                
            } else {
            
            String insQry = "insert into tbl_productstock(productstock_qty,product_id)values('"+request.getParameter("txtproductstock")+"','"+request.getParameter("eid")+"')";
            if(connect.executeCommand(insQry))
            response.sendRedirect("ProductStock.jsp");
        }
        }
        %>
   
    <body>
         <%@include file="Header.jsp" %>
        <br><br><br><br><br><br>
        <form name="frmProductStock" method="post">
            <table border="1" align="center">
                <tr>
                    <td>Product Stock</td>
                    <td><input type="text" name="txtproductstock" placeholder="Enter quantity" required="required"></td>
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
