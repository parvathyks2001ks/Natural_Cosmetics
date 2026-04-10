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
        <title>District</title>
        <%@include file="Head.jsp" %>
    </head>
    <%        String district = "", id = "";

        if (request.getParameter("btnsave") != null) {
            String District = request.getParameter("txtdistrict");
            if (!request.getParameter("txt_id").equals("")) {

                String upQry = "update tbl_district set district_name='" + District + "' where district_id='" + request.getParameter("eid") + "'";

                if (connect.executeCommand(upQry)) {
                    response.sendRedirect("District.jsp");

                } else {
                    out.println(upQry);
                }

            } else {
                String selQry = "select * from tbl_district where district_name='" + District + "'";
                ResultSet rsq = connect.selectCommand(selQry);
                if (rsq.next()) {
    %>
    <script>alert('Already Exist')</script>
    <%
    }
    else
    {
        String insQry = "insert into tbl_district(district_name)values('"+District+"')";
if(connect.executeCommand(insQry))
{
    out.println("<script>alert('Inserted')</script>");
}
else
{
    out.println("<script>alert('Failed')</script>");
    out.println(insQry);
}
    }
                    
                    
            
            
}
}
if(request.getParameter("did")!=null){
String del="delete from tbl_district where district_id='"+request.getParameter("did")+"'";
connect.executeCommand(del);
response.sendRedirect("District.jsp");
}
if (request.getParameter("eid") != null) 
{
String selQry = "select * from tbl_district where district_id='" + request.getParameter("eid") + "'";
ResultSet rsl = connect.selectCommand(selQry);
if (rsl.next()) 
{
    district = rsl.getString("district_name");
    id = rsl.getString("district_id");
}
}
        
    %>

    <body>

        <form name="frmDistrict" method="post">
            <div align="center">
                <h1>District</h1>
                <input type="hidden" value="<%=id%>" name="txt_id">
                <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
                    <tr>
                        <td>District Name</td>
                        <td><input type="text" name="txtdistrict" value="<%=district%>" placeholder="Enter placename" required="required"></td>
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
        <table border="1" cellpadding="10" style="border-collapse: collapse">
            <tr>
                <th>SI.No</th>
                <th>District</th>
                <th>Action</th>
            </tr>
            <%
                int i = 0;
                String selQry = "select * from tbl_district order by district_name asc";
                ResultSet rs = connect.selectCommand(selQry);
                while(rs.next())
                {
                    i++;
            %>
            <tr>
                <td><%=i%></td>
                <td><%=rs.getString("district_name")%></td>
                <td> <a href="District.jsp?did=<%=rs.getString("district_id")%>"><img src="../Icons/Images/delete.jpg" width="20"></a>
                    <a href="District.jsp?eid=<%=rs.getString("district_id")%>"><img src="../Icons/Images/edit.png" width="20"></a></td>
            </tr>
            <%
        }
                
                
                
            %>
        </table>
    </div>
    <%@include file="Foot.jsp" %>
</body>
</html>
