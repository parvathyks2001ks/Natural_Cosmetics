<%-- 
    Document   : District.jsp
    Created on : 14 Jan, 2022, 12:04:43 AM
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
        <title>Complaint Type</title>
        <%@include file="Head.jsp" %>
    </head>
    <%        String complainttype = "", id = "";

        if (request.getParameter("btnsave") != null) {
            String Complainttype = request.getParameter("txtcomplainttype");
            if (!request.getParameter("txt_id").equals("")) {

                String upQry = "update tbl_complainttype set complainttpe_name='" + Complainttype + "' where complainttype_id='" + request.getParameter("eid") + "'";

                if (connect.executeCommand(upQry)) {
                    response.sendRedirect("Complainttype.jsp");

                } else {
                    out.println(upQry);
                }

            } else {
                String selQry = "select * from tbl_complainttype where complainttype_name='" + Complainttype + "'";
                ResultSet rsq = connect.selectCommand(selQry);
                if (rsq.next()) {
    %>
    <script>alert('Already Exist')</script>
    <%
                } else {
                    String insQry = "insert into tbl_complainttype(complainttype_name)values('" + Complainttype + "')";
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
            String del = "delete from tbl_complainttype where complainttype_id='" + request.getParameter("did") + "'";
            connect.executeCommand(del);
            response.sendRedirect("Complainttype.jsp");
        }
        if (request.getParameter("eid") != null) {
            String selQry = "select * from tbl_complainttype where complainttype_id='" + request.getParameter("eid") + "'";
            ResultSet rsl = connect.selectCommand(selQry);
            if (rsl.next()) {
                complainttype = rsl.getString("complainttype_name");
                id = rsl.getString("complainttype_id");
            }
        }

    %>

    <body>
        <form name="frmComplainttype" method="post">
            <input type="hidden" value="<%=id%>" name="txt_id">
            <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
                <tr>
                    <td>Complainttype</td>
                    <td><input type="text" name="txtcomplainttype" value="<%=complainttype%>" placeholder="Enter complainttype" required="required"></td>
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
                <th>Complaint Type</th>
                <th>Action</th>
            </tr>
            <%
                int i = 0;
                String selQry = "select * from tbl_complainttype";
                ResultSet rs = connect.selectCommand(selQry);
                while (rs.next()) {
                    i++;
            %>
            <tr>
                <td><%=i%></td>
                <td><%=rs.getString("complainttype_name")%></td>
                <td> <a href="Complainttype.jsp?did=<%=rs.getString("complainttype_id")%>"><img src="../Icons/Images/delete.jpg" width="20"></a>
                    <a href="Complainttype.jsp?eid=<%=rs.getString("complainttype_id")%>"><img src="../Icons/Images/edit.png" width="20"></a></td>
            </tr>
            <%
                }


            %>
        </table>
        <%@include file="Foot.jsp" %>
    </body>
</html>
