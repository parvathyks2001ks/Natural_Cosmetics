<%-- 
    Document   : Place
    Created on : 14 Jan, 2022, 12:44:46 AM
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
        <title>Place</title>
        <%@include file="Head.jsp" %>
    </head>
    <%
        if(request.getParameter("btnsave")!=null)
        {
            String place = request.getParameter("txtplace");
            String district = request.getParameter("ddldistrict");
            
             String selQry = "select * from tbl_place where place_name='" + place + "'";
                ResultSet rsq = connect.selectCommand(selQry);
                if (rsq.next()) {
    %>
    <script>alert('Already Exist')</script>
    <%
    }
                else
                {
            String insQry = "insert into tbl_place(place_name,district_id)values('"+request.getParameter("txtplace")+"','"+request.getParameter("ddldistrict")+"')";
            if(connect.executeCommand(insQry))
            {
                out.println("<script>alert('Inserted')</script>");
            }
            else
            {
                out.println("<script>alert('Failed')</script>");
            }
                }
            
        }
        if(request.getParameter("did")!=null){
            String del="delete from tbl_place where place_id='"+request.getParameter("did")+"'";
            connect.executeCommand(del);
            response.sendRedirect("Place.jsp");
        }
        %>
    <body>
        <form name="frmDistrict" method="post">
            <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
                <tr>
                    <td>District</td>
                    <td>
                        <select name="ddldistrict">
                            <option>Select</option>
                            <%                        String selQry = "select * from tbl_district";
                                ResultSet rs = connect.selectCommand(selQry);

                                while (rs.next()) {

                            %>
                            <option value="<%=rs.getString("district_id")%>"><%=rs.getString("district_name")%></option>
                            <%}%>
                        </select>
                    </td>

                </tr>
                <tr>
                    <td>Place Name</td>
                    <td><input type="text" name="txtplace" placeholder="Enter placename" required="required"></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnsave" value="save">
                        <input type="reset" name="btncancel" value="cancel">
                    </td>
                </tr>
                
                 </table>
        </form>
        <br><br>
        <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
            <tr>
                <th>SI.No</th>
                <th>District</th>
                <th>PLace</th>
                <th>Action</th>
            </tr>
                <%
                int i = 0;
                String sel = "select * from tbl_place p inner join tbl_district d on p.district_id=d.district_id order by place_name";
                ResultSet rs1 = connect.selectCommand(sel);

                while (rs1.next()) {
                    i++;
            %>
            <tr>
                <td><%=i%></td>
                
                <td><%=rs1.getString("district_name")%></td>
                <td><%=rs1.getString("place_name")%></td>
                <td> <a href="Place.jsp?did=<%=rs1.getString("place_id")%>"><img src="../Icons/Images/delete.jpg" width="20"></a></td>
            </tr>
            <%
                }


            %>
            </table>
        </form>
         <%@include file="Foot.jsp" %>
    </body>
</html>
