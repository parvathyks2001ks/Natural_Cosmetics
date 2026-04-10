<%-- 
    Document   : MyRequest
    Created on : 4 Apr, 2022, 11:14:26 AM
    Author     : HP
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
       
         <form>
              <%@include file="Header.jsp" %>
                <br><br><br><br><br><br><br>   
    <table border="1"align="center">
        <tr>
           
            <th>SI NO</th>
            
            <th>details</th>
            <th>Requirement</th>
        <th>Date</th>
        <th>Reply Date</th>
       
                
            
        
              
             
           <%
              
          
            String selQry = "select * from tbl_request r inner join tbl_requirement rs on rs.requirement_id=r.requirement_id where r.customer_id='" + session.getAttribute("customerid") +"'";
            ResultSet rsc =  connect.selectCommand(selQry);
            
           
            int i=0;
             while(rsc.next())
           {
            i++;
            %>
            <tr>
                <td><%=i%></td>
             
                  
                
                    
                     <td><%=rsc.getString("request_content")%></td>
                     <td><%=rsc.getString("requirement_details")%></td>
                        <td><%=rsc.getString("request_date")%></td>
                           <td><%=rsc.getString("request_replydate")%></td>
                           
                     
                  
                              
                    
                </tr>
                <%
            }
            
            
            
            %>  
            
          
    
              
               
         </table>
        </form>
   
        
    </body>
     <br><br><br><br><br><br>
    <%@include file="Footer.jsp" %>
</html>

   