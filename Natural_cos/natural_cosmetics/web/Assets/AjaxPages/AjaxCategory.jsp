<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean>
  
<option value=""></option>
         <%
                                  String sel1="select * from tbl_subcategory where cat_id='"+request.getParameter("did")+"'";
                                    ResultSet rs1=con.selectCommand(sel1);
                                    while(rs1.next())
                                     {
                                  
                                 %> 
                                 <option value="<%=rs1.getString("subcat_id")%>"><%=rs1.getString("subcat_name")%></option>
                                 <%
                         
        }
   %>