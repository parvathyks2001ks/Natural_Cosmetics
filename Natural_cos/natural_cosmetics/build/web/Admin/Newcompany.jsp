<%-- 
    Document   : Newcompany
    Created on : 27 Feb, 2022, 11:46:17 PM
    Author     : 91907
--%>

<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="connect"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Newcompany</title>
        <%@include file="Head.jsp" %>
    </head>
   
    <body>
       <table border="1" align="center" cellpadding="10" style="border-collapse: collapse">
            <tr>
                <th>SI.No</th>
                <th>Name</th>
                <th>Address</th>
                <th>Contact</th>
                <th>Email</th>
                <th>District</th>
                <th>Place</th>
                <th>License</th>
                <th>Proof</th>
                <th>Logo</th>
                <th colspan="2">Action</th>
            </tr>
                <%
                int i = 0;
                String sel = "select * from tbl_company c inner join tbl_place p on c.place_id=p.place_id inner join tbl_district d on p.district_id=d.district_id where c.company_status=0";
                ResultSet rsc = connect.selectCommand(sel);

                while (rsc.next()) {
                    i++;
            %>
            <tr>
                <td><%=i%></td>
                
                <td><%=rsc.getString("company_name")%></td>
                <td><%=rsc.getString("company_address")%></td>
                <td><%=rsc.getString("company_contact")%></td>
                <td><%=rsc.getString("company_email")%></td>
                <td><%=rsc.getString("district_name")%></td>
                <td><%=rsc.getString("place_name")%></td>
                
                <td><img src="../Assets/Files/CompanyImages/<%=rsc.getString("company_license")%>" width="100" height="100"></td>
                <td><img src="../Assets/Files/CompanyImages/<%=rsc.getString("company_proof")%>" width="100" height="100"></td>
                <td><img src="../Assets/Files/CompanyImages/<%=rsc.getString("company_logo")%>" width="100" height="100"></td>
                
                <td> <a href="Newcompany.jsp?aid=<%=rsc.getString("company_id")%>&email=<%=rsc.getString("company_email")%>&cname=<%=rsc.getString("company_name")%>">Accept</a>
                <td> <a href="Newcompany.jsp?rid=<%=rsc.getString("company_id")%>&email=<%=rsc.getString("company_email")%>&cname=<%=rsc.getString("company_name")%>">Reject</a>
  
  
            </tr>
            <%
                }


            %>
            <%
                
                if (request.getParameter("aid") !=null){
                    String upQry = "update tbl_company set company_status='1' where company_id='" + request.getParameter("aid") + "'";
                out.println(upQry);
                if (connect.executeCommand(upQry)) {
                      DB.mailconnection m = new DB.mailconnection();
                    String mailid[] = {request.getParameter("email")};
                    String name = request.getParameter("cname");
                    String subject = "Verification Successfull";
                   

                        String text = "Respected " + name + "  \r\n \r\n"
                                + " This is from Heavenliness team,thank you for signing up to our service. \r\n"
                                + " We established Heavenliness in order to bring the dream about your home come true. \r\n"
                                + " If you have any questions,and if there is anything we can improve please reply to this email. \r\n"
                                + " we were always happy to help!. \r\n \r\n"
                                + " Team Heavenliness.";
                        boolean b = m.sendMail(mailid, subject, text);
                        System.out.println(b); 
                    response.sendRedirect("AcceptedCompanyList.jsp");
                }
                }
                if (request.getParameter("rid") !=null){
                    String upQry = "update tbl_company set company_status='2' where company_id='" + request.getParameter("rid") + "'";
                out.println(upQry);
                if (connect.executeCommand(upQry)) {
                    DB.mailconnection m = new DB.mailconnection();
                    String mailid[] = {request.getParameter("email")};
                    String name = request.getParameter("cname");
                    String subject = "Verification Rejected";
                   

                        String text = "Respected " + name + "  \r\n \r\n"
                                + " This is from Heavenliness team,thank you for signing up to our service. \r\n"
                                + " We established Heavenliness in order to bring the dream about your home come true. \r\n"
                                + " If you have any questions,and if there is anything we can improve please reply to this email. \r\n"
                                + " we were always happy to help!. \r\n \r\n"
                                + " Team Heavenliness.";
                        boolean b = m.sendMail(mailid, subject, text);
                        System.out.println(b); 
                    response.sendRedirect("RejectedCompanyList.jsp");
                }
                }
                %>
                
  

                    
                
            </table>
    </form>
     <%@include file="Foot.jsp" %>
    </body>
</html>
