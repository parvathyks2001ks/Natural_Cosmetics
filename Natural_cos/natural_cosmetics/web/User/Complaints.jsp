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
        <title>User Complaint</title>
    </head>
    <%
        String complaint = "", id = "", date="";
        
        if(request.getParameter("btnsave")!=null)
        {
            String Complaint = request.getParameter("txtcontent");
            String Date = request.getParameter("txtdate");
            
                
                
            String insQry = "insert into tbl_complaint(complaint_content,complaint_date,user_id,complainttype_id)values('"+Complaint+"',curdate(),'"+session.getAttribute("userid")+"','"+request.getParameter("ddlcomplaints")+"')";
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
        if(request.getParameter("did")!=null){
            String del="delete from tbl_complaint where complaint_id='"+request.getParameter("did")+"'";
            connect.executeCommand(del);
            response.sendRedirect("Complaints.jsp");
        }
    
        
        %>
   
    <body>
        <%@include file="Header.jsp" %>
        <br><br><br><br><br><br>
        <form name="frmComplaints" method="post">
            <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
                <tr>
                    <td>Complaints</td>
                    <td>
                        <select name="ddlcomplaints">
                            <option>Select Category</option>
                            <%                        String selQry = "select * from tbl_complainttype";
                                ResultSet rs = connect.selectCommand(selQry);

                                while (rs.next()) {

                            %>
                            <option value="<%=rs.getString("complainttype_id")%>"><%=rs.getString("complainttype_name")%></option>
                            <%
                                }
                            %>
                        </select>
                    </td>

                </tr>
                <tr>
                    <td>Content</td>
                    <td><textarea type="text" name="txtcontent" placeholder="Enter content" required="required"></textarea></td>
                </tr>
                
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnsave" value="submit">
                        
                    </td>
                    
                </tr>
            </table>
        </form>
                        <br><br>
        <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
            <tr>
                <th>SI.No</th>
                <th>Complaints</th>
                <th>Content</th>
                <th>Complaint Reply</th>
                <th>Action</th>
            </tr>
        <br><br>
       
            <%
                int i = 0;
                String selQry1 = "select * from tbl_complaint c inner join tbl_complainttype ct on ct.complainttype_id=c.complainttype_id where c.user_id='"+session.getAttribute("userid")+"'";
               // out.println(selQry1);
                ResultSet rsc = connect.selectCommand(selQry1);
                while(rsc.next())
                {
                    i++;
                    %>
                    <tr>
                        <td><%=i%></td>
                        <td><%=rsc.getString("complainttype_name")%></td>
                        <td><%=rsc.getString("complaint_content")%></td>
                        <td><%=rsc.getString("complaint_reply")%></td>
                        <td> <a href="Complaints.jsp?did=<%=rsc.getString("complaint_id")%>"><img src="../Icons/Images/delete.jpg" width="20"></a></td>
                    </tr>
                   
                    <%
                }
                
                
                
                %>
        </table>
    </body>
    <br><br><br><br><br>
    <%@include file="Footer.jsp" %>
</html>
