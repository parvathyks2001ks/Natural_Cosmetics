<%-- 
    Document   : Subcategory
    Created on : 31 Jan, 2022, 12:32:02 AM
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
        <title>Sub category</title>
        <%@include file="Head.jsp" %>
    </head>
    <%
        if (request.getParameter("btnsave") != null)
        {
            String subcat = request.getParameter("txtsubcat");
            String cat = request.getParameter("ddlcat");
 String selQry = "select * from tbl_subcategory where subcat_name='" + subcat + "'";
                ResultSet rsq = connect.selectCommand(selQry);
                if (rsq.next()) {
    %>
    <script>alert('Already Exist')</script>
    <%
    }
    else
    {
     
            String insQry = "insert into tbl_subcategory(subcat_name,cat_id)values('" + subcat + "','"+cat+"')";
//            out.println(insQry);
            if (connect.executeCommand(insQry)) {
                out.println("<script>alert('Inserted')</script>");
            } else {
                out.println("<script>alert('Failed')</script>");
                out.println(insQry);
            }
    }
        }
        
        if(request.getParameter("did")!=null){
            String del="delete from tbl_subcategory where subcat_id='"+request.getParameter("did")+"'";
            connect.executeCommand(del);
            response.sendRedirect("Subcategory.jsp");
        }
        
            

    %>

    <body>
        <form name="frmDistrict" method="post">
        <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
                <tr>
                    <td>Category</td>
                    <td>
                        <select name="ddlcat">
                            <option>Select Category</option>
                            <%                        String selQry = "select * from tbl_category";
                                ResultSet rs = connect.selectCommand(selQry);

                                while (rs.next()) {

                            %>
                            <option value="<%=rs.getString("cat_id")%>"><%=rs.getString("cat_name")%></option>
                            <%}%>
                        </select>
                    </td>

                </tr>
                <tr>
                    <td>Sub category</td>
                    <td><input type="text" name="txtsubcat" placeholder="Enter productname" required="required"></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnsave" value="save">
                        <input type="reset" name="btnsave" value="cancel">
                    </td>

                </tr>
            </table>
        </form>
        <br><br>
        <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
            <tr>
                <th>SI.No</th>
                <th>Category</th>
                <th>Sub category</th>
                <th>Action</th>
            </tr>
            <%
                int i = 0;
                String sel = "select * from tbl_subcategory s inner join tbl_category c on s.cat_id=c.cat_id";
                ResultSet rs1 = connect.selectCommand(sel);

                while (rs1.next()) {
                    i++;
            %>
            <tr>
                <td><%=i%></td>
                
                <td><%=rs1.getString("cat_name")%></td>
                <td><%=rs1.getString("subcat_name")%></td>
                <td> <a href="Subcategory.jsp?did=<%=rs1.getString("subcat_id")%>"><img src="../Icons/Images/delete.jpg" width="20"></a></td>
            </tr>
            <%
                }


            %>
        </table>
         <%@include file="Foot.jsp" %>
    </body>
</html>
