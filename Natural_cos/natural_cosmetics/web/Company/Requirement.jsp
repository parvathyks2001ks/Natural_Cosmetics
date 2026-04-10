<%-- 
    Document   : Requirement
    Created on : 4 Apr, 2022, 10:15:39 AM
    Author     : 91907
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="connect"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Requirements</title>
    </head>
    <%
        if (request.getParameter("btnsave")!= null) 
        {
        String insQry="insert into tbl_requirement(requirement_details ,company_id,requirement_date,requirementpost_date)values('"+request.getParameter("txtdetails")+"','"+session.getAttribute("companyid")+"','"+request.getParameter("txtdate")+"',curdate())";
        out.println(insQry);
        if(connect.executeCommand(insQry))
        {
            out.println("<script>alert('Sent')</script>");
        }
        else{
          out.println("<script>alert('Failed')</script>");  
        }
        }
            %>
            <%
            
            
        
          if(request.getParameter("did")!=null){
            String del="delete from tbl_requirement where  requirement_id='"+request.getParameter("did")+"'";
            connect.executeCommand(del);
            response.sendRedirect("Requirement.jsp");
          }
            %>
    <body>
        <%@include file="Header.jsp" %>
        <br><br><br><br><br><br>
        <form name="frmRequirement" method="post">
         <table border="1" align="center">
                <tr>
                    <td>Details</td>
                    <td><textarea name="txtdetails" placeholder="Enter details" required="required" autocomplete="off" autofocus="autofocus"></textarea></td>
                </tr>
                <tr>
                    <td>Required Date</td>
                    <td><input type="date" name="txtdate" placeholder="Enter date" required="required" autocomplete="off" autofocus="autofocus"></td>
                </tr>
                 <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnsave" value="send">
                    </td>
                    
                </tr>
         </table>
        </form>
        <br><br>
        <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
            <tr>
                <th>SI.No</th>
                <th>Details</th>
                <th>Required Date</th>
                <th colspan="2">Action</th>
            </tr>  
            <%
                int i = 0;
                String selQry = "select * from tbl_requirement where company_id='"+session.getAttribute("companyid")+"'";
                ResultSet rs = connect.selectCommand(selQry);
                
           
                while(rs.next())
                {
                    i++;
                    %>
                    <tr>
                        <td><%=i%></td>
                        <td><%=rs.getString("requirement_details")%></td>
                         <td><%=rs.getString("requirement_date")%></td>
                        <td> <a href="Requirement.jsp?did=<%=rs.getString("requirement_id")%>">Delete</a>
                        
                    </tr>
                      <%
                }
              
                %>
        </table>
    </body>
     <br><br><br><br><br>
                <%@include file="Footer.jsp" %>
</html>
