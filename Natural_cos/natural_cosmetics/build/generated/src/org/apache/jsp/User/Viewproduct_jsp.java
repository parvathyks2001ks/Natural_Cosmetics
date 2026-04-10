package org.apache.jsp.User;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.ResultSet;

public final class Viewproduct_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  static {
    _jspx_dependants = new java.util.ArrayList<String>(2);
    _jspx_dependants.add("/User/Header.jsp");
    _jspx_dependants.add("/User/Footer.jsp");
  }

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write('\n');
      out.write('\n');
      DB.ConnectionClass connect = null;
      synchronized (_jspx_page_context) {
        connect = (DB.ConnectionClass) _jspx_page_context.getAttribute("connect", PageContext.PAGE_SCOPE);
        if (connect == null){
          connect = new DB.ConnectionClass();
          _jspx_page_context.setAttribute("connect", connect, PageContext.PAGE_SCOPE);
        }
      }
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("    <head>\n");
      out.write("        <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\">\n");
      out.write("        <title>View product</title>\n");
      out.write("         <link rel=\"stylesheet\" href=\"https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css\">\n");
      out.write("\n");
      out.write("        <!-- jQuery library -->\n");
      out.write("        <script src=\"https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js\"></script>\n");
      out.write("\n");
      out.write("        <!-- Popper JS -->\n");
      out.write("        <script src=\"https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js\"></script>\n");
      out.write("\n");
      out.write("        <!-- Latest compiled JavaScript -->\n");
      out.write("        <script src=\"https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js\"></script>\n");
      out.write("        <style>\n");
      out.write("            .custom-alert-box{\n");
      out.write("                width: 20%;\n");
      out.write("                height: 10%;\n");
      out.write("                position: fixed;\n");
      out.write("                bottom: 0;\n");
      out.write("                right: 0;\n");
      out.write("                left: auto;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .success {\n");
      out.write("                color: #3c763d;\n");
      out.write("                background-color: #dff0d8;\n");
      out.write("                border-color: #d6e9c6;\n");
      out.write("                display: none;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .failure {\n");
      out.write("                color: #a94442;\n");
      out.write("                background-color: #f2dede;\n");
      out.write("                border-color: #ebccd1;\n");
      out.write("                display: none;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .warning {\n");
      out.write("                color: #8a6d3b;\n");
      out.write("                background-color: #fcf8e3;\n");
      out.write("                border-color: #faebcc;\n");
      out.write("                display: none;\n");
      out.write("            }\n");
      out.write("        </style>\n");
      out.write("    </head>\n");
      out.write("    <body>\n");
      out.write("        ");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("\t<meta charset=\"UTF-8\">\n");
      out.write("\t<meta http-equiv=\"X-UA-Compatible\" content=\"IE=edge\">\n");
      out.write("\t<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n");
      out.write("\t<meta name=\"description\" content=\"Responsive Bootstrap4 Shop Template, Created by Imran Hossain from https://imransdesign.com/\">\n");
      out.write("\n");
      out.write("\t<!-- title -->\n");
      out.write("\t<title>Fruitkha</title>\n");
      out.write("\n");
      out.write("\t<!-- favicon -->\n");
      out.write("\t<link rel=\"shortcut icon\" type=\"image/png\" href=\"../Assets/Templates/assets/img/favicon.png\">\n");
      out.write("\t<!-- google font -->\n");
      out.write("\t<link href=\"https://fonts.googleapis.com/css?family=Open+Sans:300,400,700\" rel=\"stylesheet\">\n");
      out.write("\t<link href=\"https://fonts.googleapis.com/css?family=Poppins:400,700&display=swap\" rel=\"stylesheet\">\n");
      out.write("\t<!-- fontawesome -->\n");
      out.write("\t<link rel=\"stylesheet\" href=\"../Assets/Templates/assets/css/all.min.css\">\n");
      out.write("\t<!-- bootstrap -->\n");
      out.write("\t<link rel=\"stylesheet\" href=\"../Assets/Templates/assets/bootstrap/css/bootstrap.min.css\">\n");
      out.write("\t<!-- owl carousel -->\n");
      out.write("\t<link rel=\"stylesheet\" href=\"../Assets/Templates/assets/css/owl.carousel.css\">\n");
      out.write("\t<!-- magnific popup -->\n");
      out.write("\t<link rel=\"stylesheet\" href=\"../Assets/Templates/assets/css/magnific-popup.css\">\n");
      out.write("\t<!-- animate css -->\n");
      out.write("\t<link rel=\"stylesheet\" href=\"../Assets/Templates/assets/css/animate.css\">\n");
      out.write("\t<!-- mean menu css -->\n");
      out.write("\t<link rel=\"stylesheet\" href=\"../Assets/Templates/assets/css/meanmenu.min.css\">\n");
      out.write("\t<!-- main style -->\n");
      out.write("\t<link rel=\"stylesheet\" href=\"../Assets/Templates/assets/css/main.css\">\n");
      out.write("\t<!-- responsive -->\n");
      out.write("\t<link rel=\"stylesheet\" href=\"../Assets/Templates/assets/css/responsive.css\">\n");
      out.write("\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("\t\n");
      out.write("\t<!--PreLoader-->\n");
      out.write("    <div class=\"loader\">\n");
      out.write("        <div class=\"loader-inner\">\n");
      out.write("            <div class=\"circle\"></div>\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
      out.write("    <!--PreLoader Ends-->\n");
      out.write("\t\n");
      out.write("\t<!-- header -->\n");
      out.write("        <div class=\"top-header-area\" id=\"sticker\" style=\"background-color: black\">\n");
      out.write("\t\t<div class=\"container\">\n");
      out.write("\t\t\t<div class=\"row\">\n");
      out.write("\t\t\t\t<div class=\"col-lg-12 col-sm-12 text-center\">\n");
      out.write("\t\t\t\t\t<div class=\"main-menu-wrap\">\n");
      out.write("\t\t\t\t\t\t<!-- logo -->\n");
      out.write("\t\t\t\t\t\t<div class=\"site-logo\">\n");
      out.write("\t\t\t\t\t\t\t<a href=\"index.html\">\n");
      out.write("\t\t\t\t\t\t\t\t<!--<img src=\"../Assets/Templates/assets/img/logo.png\" alt=\"\">-->\n");
      out.write("\t\t\t\t\t\t\t</a>\n");
      out.write("\t\t\t\t\t\t</div>\n");
      out.write("\t\t\t\t\t\t<!-- logo -->\n");
      out.write("\n");
      out.write("\t\t\t\t\t\t<!-- menu start -->\n");
      out.write("\t\t\t\t\t\t<nav class=\"main-menu\">\n");
      out.write("\t\t\t\t\t\t\t<ul>\n");
      out.write("                                                            <li class=\"current-list-item\"><a href=\"Homepage.jsp\">Home</a>\n");
      out.write("\t\t\t\t\t\t\t\t\t<ul class=\"sub-menu\">\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\n");
      out.write("\t\t\t\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t\t\t\t</li>\n");
      out.write("<!--\t\t\t\t\t\t\t\t<li><a href=\"about.html\">About</a></li>-->\n");
      out.write("\t\t\t\t\t\t\t\t<li><a href=\"#\">Privacy</a>\n");
      out.write("\t\t\t\t\t\t\t\t\t<ul class=\"sub-menu\">\n");
      out.write("                                                                            <li><a href=\"Myprofile.jsp\">My Profile</a></li>\n");
      out.write("                                                                            <li><a href=\"Editprofile.jsp\">Edit Profile</a></li>\n");
      out.write("                                                                            <li><a href=\"Changepassword.jsp\">Change Password</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t<!--<li><a href=\"checkout.html\">Check Out</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t<li><a href=\"contact.html\">Contact</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t<li><a href=\"news.html\">News</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t<li><a href=\"shop.html\">Shop</a></li>-->\n");
      out.write("\t\t\t\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t\t\t\t</li>\n");
      out.write("\t\t\t\t\t\t\t\t<li><a href=\"news.html\">Complaint</a>\n");
      out.write("\t\t\t\t\t\t\t\t\t<ul class=\"sub-menu\">\n");
      out.write("\t\t\t\t\t\t\t\t\t\t<li><a href=\"Complaints.jsp\">Complaint</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t<!--<li><a href=\"ViewReply.jsp\">View Reply</a></li>-->\n");
      out.write("                                                                                <li><a href=\"Feedback.jsp\">Feedback</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t\t\t\t</li>\n");
      out.write("                                                                <li><a href=\"../User/MyOrders.jsp\">MyOders</a></li>\n");
      out.write("                                                                <li><a href=\"../User/ViewRequirements.jsp\">ViewRequirement</a></li>\n");
      out.write("                                                                <li><a href=\"../Guest/Login.jsp\">Logout</a></li>\n");
      out.write("<!--\t\t\t\t\t\t\t\t<li><a href=\"shop.html\">Shop</a>\n");
      out.write("\t\t\t\t\t\t\t\t\t<ul class=\"sub-menu\">\n");
      out.write("\t\t\t\t\t\t\t\t\t\t<li><a href=\"shop.html\">Shop</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t<li><a href=\"checkout.html\">Check Out</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t<li><a href=\"single-product.html\">Single Product</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t<li><a href=\"cart.html\">Cart</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t\t\t\t</li>-->\n");
      out.write("\t\t\t\t\t\t\t\t<li>\n");
      out.write("\t\t\t\t\t\t\t\t\t<div class=\"header-icons\">\n");
      out.write("                                                                            <a class=\"shopping-cart\" href=\"mycart.jsp\"><i class=\"fas fa-shopping-cart\"></i></a>\n");
      out.write("                                                                            <a class=\"mobile-hide search-bar-icon\" href=\"Viewproduct.jsp\"><i class=\"fas fa-search\"></i></a>\n");
      out.write("\t\t\t\t\t\t\t\t\t</div>\n");
      out.write("\t\t\t\t\t\t\t\t</li>\n");
      out.write("\t\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t\t</nav>\n");
      out.write("\t\t\t\t\t\t<a class=\"mobile-show search-bar-icon\" href=\"#\"><i class=\"fas fa-search\"></i></a>\n");
      out.write("\t\t\t\t\t\t<div class=\"mobile-menu\"></div>\n");
      out.write("\t\t\t\t\t\t<!-- menu end -->\n");
      out.write("\t\t\t\t\t</div>\n");
      out.write("\t\t\t\t</div>\n");
      out.write("\t\t\t</div>\n");
      out.write("\t\t</div>\n");
      out.write("\t</div>\n");
      out.write("\t<!-- end header -->");
      out.write("\n");
      out.write("                <br><br><br><br><br><br><br> \n");
      out.write("        <a href=\"Homepage.jsp\">Back</a>\n");
      out.write("        <div class=\"custom-alert-box\">\n");
      out.write("            <div class=\"alert-box success\">Successful Added to Cart !!!</div>\n");
      out.write("            <div class=\"alert-box failure\">Failed to Add Cart !!!</div>\n");
      out.write("            <div class=\"alert-box warning\">Already Added to Cart !!!</div>\n");
      out.write("        </div>\n");
      out.write("        <form method=\"post\">\n");
      out.write("            <table align=\"center\" cellapdding=\"10\" align=\"center\">\n");
      out.write("\n");
      out.write("                \n");
      out.write("                    <td>Category</td>\n");
      out.write("                    <td>\n");
      out.write("                        <select name=\"ddlcat\"  id=\"ddlcat\"onchange=\"getCategory(this.value)\">\n");
      out.write("                            <option value=\"\">---Select---</option>\n");
      out.write("                            ");

                                String selQury = "select * from tbl_category";
                                ResultSet rs1 = connect.selectCommand(selQury);

                                while (rs1.next()) {

                            
      out.write("\n");
      out.write("                            <option value=\"");
      out.print(rs1.getString("cat_id"));
      out.write('"');
      out.write('>');
      out.print(rs1.getString("cat_name"));
      out.write("</option>\n");
      out.write("                            ");

                                }
                            
      out.write("\n");
      out.write("                        </select>       &ensp;&ensp;&ensp;&ensp;\n");
      out.write("    &ensp;&ensp;&ensp;&ensp;\n");
      out.write("                    </td>\n");
      out.write("                \n");
      out.write("                &ensp;&ensp;&ensp;&ensp;\n");
      out.write("    &ensp;&ensp;&ensp;&ensp;\n");
      out.write("\n");
      out.write("\n");
      out.write("                <td>Subcategory</td>\n");
      out.write("                <td>\n");
      out.write("                    <select id=\"ddlsubcat\" name=\"ddlsubcat\" onchange=\"getData()\">\n");
      out.write("                        <option value=\"\">---Select---</option> \n");
      out.write("                    </select>\n");
      out.write("                </td>\n");
      out.write("                </tr>\n");
      out.write("\n");
      out.write("            </table>\n");
      out.write("\n");
      out.write("               \n");
      out.write("                    <div id=\"search\">\n");
      out.write("                        <table cellpadding=\"100\">\n");
      out.write("                            <tr>\n");
      out.write("                                ");

                                
                                
                                    String selQry1 = "select * from tbl_product p inner join tbl_subcategory s on s.subcat_id=p.subcat_id inner join tbl_category c on c.cat_id=s.cat_id inner join tbl_company co on co.company_id=p.company_id";
                                    ResultSet rsc = connect.selectCommand(selQry1);
                                    int i = 0;
                                    while (rsc.next()) {
                                        i++;
                                
      out.write("\n");
      out.write("\n");
      out.write("                                <td><p><img src=\"../Assets/Files/ProductImages/");
      out.print(rsc.getString("product_image"));
      out.write("\" width=\"80\" height=\"80\"><br>\n");
      out.write("                                        ");
      out.print(rsc.getString("product_name"));
      out.write("<br>\n");
      out.write("                                        ");
      out.print(rsc.getString("cat_name"));
      out.write("<br>\n");
      out.write("                                        ");
      out.print(rsc.getString("subcat_name"));
      out.write("<br>\n");
      out.write("                                        ");
      out.print(rsc.getString("product_description"));
      out.write("<br>\n");
      out.write("                                        ");
      out.print(rsc.getString("product_rate"));
      out.write("\n");
      out.write("                                        <br>\n");
      out.write("                                <a href=\"ViewGallery.jsp?pgid=");
      out.print(rsc.getString("product_id"));
      out.write("\">Gallery</a>\n");
      out.write("                                <br>\n");
      out.write("                                ");

                                    String stock = "select sum(productstock_qty) as stock from tbl_productstock where product_id = '" + rsc.getString("product_id") + "'";
                                    ResultSet rsST = connect.selectCommand(stock);
                                    rsST.next();
                                    if (rsST.getString("stock") != null) {
                                        int stocks = Integer.parseInt(rsST.getString("stock"));
                                        if (stocks > 0) {
                                
      out.write("\n");
      out.write("                                <a href=\"javascript:void(0)\" onclick=\"addCart('");
      out.print(rsc.getString("product_id"));
      out.write("')\" class=\"btn btn-success btn-block\">Add to Cart</a>\n");
      out.write("                                ");

                                } else if (stocks == 0) {
                                
      out.write("\n");
      out.write("                                <a href=\"javascript:void(0)\" class=\"btn btn-danger btn-block\">Out of Stock</a>\n");
      out.write("                                ");

                                    }
                                } else {
                                
      out.write("\n");
      out.write("                                <a href=\"javascript:void(0)\" class=\"btn btn-warning btn-block\">Stock Not Found</a>\n");
      out.write("                                ");

                                    }
                                
      out.write("\n");
      out.write("                                ");

                                    String selc="select * from tbl_requirement where company_id="+rsc.getString("company_id")+"'";
                                ResultSet rse = connect.selectCommand(selc);
                                if(rse.next())
                                {
                                
      out.write("\n");
      out.write("                                 <td> <a href=\" ViewRequirement.jsp?cid=");
      out.print(rsc.getString("company_id"));
      out.write("\">View Company Material Requirement</a>\n");
      out.write("                                \n");
      out.write("                                ");

                                }
                                
      out.write("\n");
      out.write("                                  </p>                                                                  \n");
      out.write("                        </td>\n");
      out.write("\n");
      out.write("                        ");

                            if (i == 4) {
                        
      out.write("\n");
      out.write("                    </tr>\n");
      out.write("                    <tr>\n");
      out.write("                        ");

                                i=0;
                                }
                            }

                        
      out.write("\n");
      out.write("                    </tr>\n");
      out.write("\n");
      out.write("                        </table>\n");
      out.write("                    </div>\n");
      out.write("                            \n");
      out.write("                            </form>\n");
      out.write("\n");
      out.write("                        \n");
      out.write("                            <script src=\"../Assets/JQuery/jQuery.js\"></script>\n");
      out.write("\n");
      out.write("                            <script>\n");
      out.write("                            function getCategory(did)\n");
      out.write("                            {\n");
      out.write("\n");
      out.write("                                $.ajax({url: \"../Assets/AjaxPages/AjaxCategory.jsp?did=\" + did,\n");
      out.write("                                    success: function(result) {\n");
      out.write("\n");
      out.write("                                        $(\"#ddlsubcat\").html(result);\n");
      out.write("                                        getData()\n");
      out.write("                                    }});\n");
      out.write("                            }\n");
      out.write("                             function getData()\n");
      out.write("                            {\n");
      out.write("                                var subcat = document.getElementById(\"ddlsubcat\").value;\n");
      out.write("                                var cat = document.getElementById(\"ddlcat\").value;\n");
      out.write("                                  // alert(subcat);\n");
      out.write("                                   //alert(cat);\n");
      out.write("                                $.ajax({url: \"../Assets/AjaxPages/AjaxData.jsp?subcat=\" + subcat + \"&cat=\" + cat,\n");
      out.write("                                    success: function(result) {\n");
      out.write("\n");
      out.write("                                        $(\"#search\").html(result);\n");
      out.write("                                    }});\n");
      out.write("                            }\n");
      out.write("                             function addCart(id)\n");
      out.write("                                    {\n");
      out.write("                                        $.ajax({\n");
      out.write("                                            url: \"../Assets/AjaxPages/Ajaxaddcart.jsp?id=\" + id,\n");
      out.write("                                            success: function(response) {\n");
      out.write("                                                if (response.trim() === \"Added to Cart\")\n");
      out.write("                                                {\n");
      out.write("                                                    $(\"div.success\").fadeIn(300).delay(1500).fadeOut(400);\n");
      out.write("                                                }\n");
      out.write("                                                else if (response.trim() === \"Already Added to Cart\")\n");
      out.write("                                                {\n");
      out.write("                                                    $(\"div.warning\").fadeIn(300).delay(1500).fadeOut(400);\n");
      out.write("                                                }\n");
      out.write("                                                else\n");
      out.write("                                                {\n");
      out.write("                                                    $(\"div.failure\").fadeIn(300).delay(1500).fadeOut(400);\n");
      out.write("                                                }\n");
      out.write("                                            }\n");
      out.write("                                        });\n");
      out.write("                                    }\n");
      out.write("                           \n");
      out.write("                            </script>\n");
      out.write("    </body>\n");
      out.write("     <br><br><br><br><br><br>\n");
      out.write("    ");
      out.write("\t<!-- footer -->\n");
      out.write("\t<div class=\"footer-area\">\n");
      out.write("\t\t<div class=\"container\">\n");
      out.write("\t\t\t<div class=\"row\">\n");
      out.write("\t\t\t\t<div class=\"col-lg-3 col-md-6\">\n");
      out.write("\t\t\t\t\t<div class=\"footer-box about-widget\">\n");
      out.write("\t\t\t\t\t\t<h2 class=\"widget-title\">About us</h2>\n");
      out.write("\t\t\t\t\t\t<p>Ut enim ad minim veniam perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae.</p>\n");
      out.write("\t\t\t\t\t</div>\n");
      out.write("\t\t\t\t</div>\n");
      out.write("\t\t\t\t<div class=\"col-lg-3 col-md-6\">\n");
      out.write("\t\t\t\t\t<div class=\"footer-box get-in-touch\">\n");
      out.write("\t\t\t\t\t\t<h2 class=\"widget-title\">Get in Touch</h2>\n");
      out.write("\t\t\t\t\t\t<ul>\n");
      out.write("\t\t\t\t\t\t\t<li>34/8, East Hukupara, Gifirtok, Sadan.</li>\n");
      out.write("\t\t\t\t\t\t\t<li>support@fruitkha.com</li>\n");
      out.write("\t\t\t\t\t\t\t<li>+00 111 222 3333</li>\n");
      out.write("\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t</div>\n");
      out.write("\t\t\t\t</div>\n");
      out.write("\t\t\t\t<div class=\"col-lg-3 col-md-6\">\n");
      out.write("\t\t\t\t\t<div class=\"footer-box pages\">\n");
      out.write("\t\t\t\t\t\t<h2 class=\"widget-title\">Pages</h2>\n");
      out.write("\t\t\t\t\t\t<ul>\n");
      out.write("                                                    <li><a href=\"Homepage.jsp\">Home</a></li>\n");
      out.write("\t\t\t\t\t\t\t<li><a href=\"about.html\">About</a></li>\n");
      out.write("                                                        <li><a href=\"Viewproduct.jsp\">Shop</a></li>\n");
      out.write("\t\t\t\t\t\t\t<li><a href=\"news.html\">News</a></li>\n");
      out.write("\t\t\t\t\t\t\t<li><a href=\"contact.html\">Contact</a></li>\n");
      out.write("\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t</div>\n");
      out.write("\t\t\t\t</div>\n");
      out.write("\t\t\t\t<div class=\"col-lg-3 col-md-6\">\n");
      out.write("\t\t\t\t\t<div class=\"footer-box subscribe\">\n");
      out.write("\t\t\t\t\t\t<h2 class=\"widget-title\">Subscribe</h2>\n");
      out.write("\t\t\t\t\t\t<p>Subscribe to our mailing list to get the latest updates.</p>\n");
      out.write("\t\t\t\t\t\t<form action=\"index.html\">\n");
      out.write("\t\t\t\t\t\t\t<input type=\"email\" placeholder=\"Email\">\n");
      out.write("\t\t\t\t\t\t\t<button type=\"submit\"><i class=\"fas fa-paper-plane\"></i></button>\n");
      out.write("\t\t\t\t\t\t</form>\n");
      out.write("\t\t\t\t\t</div>\n");
      out.write("\t\t\t\t</div>\n");
      out.write("\t\t\t</div>\n");
      out.write("\t\t</div>\n");
      out.write("\t</div>\n");
      out.write("\t<!-- end footer -->\n");
      out.write("\t\n");
      out.write("\t<!-- copyright -->\n");
      out.write("\t<div class=\"copyright\">\n");
      out.write("\t\t<div class=\"container\">\n");
      out.write("\t\t\t<div class=\"row\">\n");
      out.write("\t\t\t\t<div class=\"col-lg-6 col-md-12\">\n");
      out.write("\t\t\t\t\t<p>Copyrights &copy; 2019 - <a href=\"https://imransdesign.com/\">Imran Hossain</a>,  All Rights Reserved.<br>\n");
      out.write("\t\t\t\t\t\tDistributed By - <a href=\"https://themewagon.com/\">Themewagon</a>\n");
      out.write("\t\t\t\t\t</p>\n");
      out.write("\t\t\t\t</div>\n");
      out.write("\t\t\t\t<div class=\"col-lg-6 text-right col-md-12\">\n");
      out.write("\t\t\t\t\t<div class=\"social-icons\">\n");
      out.write("\t\t\t\t\t\t<ul>\n");
      out.write("\t\t\t\t\t\t\t<li><a href=\"#\" target=\"_blank\"><i class=\"fab fa-facebook-f\"></i></a></li>\n");
      out.write("\t\t\t\t\t\t\t<li><a href=\"#\" target=\"_blank\"><i class=\"fab fa-twitter\"></i></a></li>\n");
      out.write("\t\t\t\t\t\t\t<li><a href=\"#\" target=\"_blank\"><i class=\"fab fa-instagram\"></i></a></li>\n");
      out.write("\t\t\t\t\t\t\t<li><a href=\"#\" target=\"_blank\"><i class=\"fab fa-linkedin\"></i></a></li>\n");
      out.write("\t\t\t\t\t\t\t<li><a href=\"#\" target=\"_blank\"><i class=\"fab fa-dribbble\"></i></a></li>\n");
      out.write("\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t</div>\n");
      out.write("\t\t\t\t</div>\n");
      out.write("\t\t\t</div>\n");
      out.write("\t\t</div>\n");
      out.write("\t</div>\n");
      out.write("\t<!-- end copyright -->\n");
      out.write("\t\n");
      out.write("\t<!-- jquery -->\n");
      out.write("\t<script src=\"../Assets/Templates/assets/js/jquery-1.11.3.min.js\"></script>\n");
      out.write("\t<!-- bootstrap -->\n");
      out.write("\t<script src=\"../Assets/Templates/assets/bootstrap/js/bootstrap.min.js\"></script>\n");
      out.write("\t<!-- count down -->\n");
      out.write("\t<script src=\"../Assets/Templates/assets/js/jquery.countdown.js\"></script>\n");
      out.write("\t<!-- isotope -->\n");
      out.write("\t<script src=\"../Assets/Templates/assets/js/jquery.isotope-3.0.6.min.js\"></script>\n");
      out.write("\t<!-- waypoints -->\n");
      out.write("\t<script src=\"../Assets/Templates/assets/js/waypoints.js\"></script>\n");
      out.write("\t<!-- owl carousel -->\n");
      out.write("\t<script src=\"../Assets/Templates/assets/js/owl.carousel.min.js\"></script>\n");
      out.write("\t<!-- magnific popup -->\n");
      out.write("\t<script src=\"../Assets/Templates/assets/js/jquery.magnific-popup.min.js\"></script>\n");
      out.write("\t<!-- mean menu -->\n");
      out.write("\t<script src=\"../Assets/Templates/assets/js/jquery.meanmenu.min.js\"></script>\n");
      out.write("\t<!-- sticker js -->\n");
      out.write("\t<script src=\"../Assets/Templates/assets/js/sticker.js\"></script>\n");
      out.write("\t<!-- main js -->\n");
      out.write("\t<script src=\"../Assets/Templates/assets/js/main.js\"></script>");
      out.write("\n");
      out.write("                            </html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
