<%-- 
    Document   : Category
    Created on : 31 Jan, 2022, 12:16:55 AM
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
        <title>Category</title>
        <%@include file="Head.jsp" %>
    </head>
    <%        String Category = "", id = "";

        if (request.getParameter("btnsave") != null) {
            String cat = request.getParameter("txtcat");
            if (!request.getParameter("txt_id").equals("")) {

                String upQry = "update tbl_category set cat_name='" + cat + "' where cat_id='" + request.getParameter("eid") + "'";

                if (connect.executeCommand(upQry)) {
                    response.sendRedirect("Category.jsp");

                } else {
                    out.println(upQry);
                }

            } else {
                String selQry = "select * from tbl_category where cat_name='" + cat + "'";
                ResultSet rsq = connect.selectCommand(selQry);
                if (rsq.next()) {
                        %>
                        <script>alert('Already Exist')</script>
                        <%
                } else {
                    String insQry = "insert into tbl_category(cat_name)values('" + cat + "')";
                    if (connect.executeCommand(insQry)) {
                        out.println("<script>alert('Inserted')</script>");
                    } else {
                        out.println("<script>alert('Failed')</script>");
                        out.println(insQry);
                    }
                }
            }
        }
        if (request.getParameter("did") != null) {
            String del = "delete from tbl_category where cat_id='" + request.getParameter("did") + "'";
            connect.executeCommand(del);
            response.sendRedirect("Category.jsp");
        }
        if (request.getParameter("eid") != null) {
            String selQry = "select * from tbl_category where cat_id='" + request.getParameter("eid") + "'";
            ResultSet rsl = connect.selectCommand(selQry);
            if (rsl.next()) {
                Category = rsl.getString("cat_name");
                id = rsl.getString("cat_id");
            }
        }

    %>

    <body>
        <form name="frmCategory" method="post">
            <input type="hidden" value="<%=id%>" name="txt_id">
            <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
                <tr>
                    <td>Category Name</td>
                    <td><input type="text" name="txtcat" value="<%=Category%>" placeholder="Enter categoryname" required="required"></td>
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
                <th>Action</th>
            </tr>
            <%
                int i = 0;
                String selQry = "select * from tbl_category";
                ResultSet rs = connect.selectCommand(selQry);
                while (rs.next()) {
                    i++;
            %>
            <tr>
                <td><%=i%></td>
                <td><%=rs.getString("cat_name")%></td>
                <td> <a href="Category.jsp?did=<%=rs.getString("cat_id")%>"><img src="../Icons/Images/delete.jpg" width="20"></a>
                    <a href="Category.jsp?eid=<%=rs.getString("cat_id")%>"><img src="../Icons/Images/edit.png" width="20"></a></td>
            </tr>
            <%
                }


            %>
        </table>
        <%@include file="Foot.jsp" %>
    </body>
</html>
