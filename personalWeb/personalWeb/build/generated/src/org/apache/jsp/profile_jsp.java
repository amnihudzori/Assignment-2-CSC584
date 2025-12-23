package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class profile_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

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

      out.write("\r\n");
      out.write("<!DOCTYPE html>\r\n");
      out.write("<html>\r\n");
      out.write("<head>\r\n");
      out.write("    <title>Profile Output</title>\r\n");
      out.write("    <style>\r\n");
      out.write("        body {\r\n");
      out.write("            font-family: 'Segoe UI', Arial, sans-serif;\r\n");
      out.write("            background: url(\"https://images.saymedia-content.com/.image/t_share/MTkyOTkyMzE2OTQ3MjQ0MjUz/website-background-templates.jpg\") no-repeat center center fixed;\r\n");
      out.write("            background-size: cover;\r\n");
      out.write("            padding: 50px 0;\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        .card {\r\n");
      out.write("            width: 480px;\r\n");
      out.write("            background: rgba(255, 255, 255, 0.92);\r\n");
      out.write("            padding: 30px 28px;\r\n");
      out.write("            margin: auto;\r\n");
      out.write("            border-radius: 15px;\r\n");
      out.write("            box-shadow: 0 0 25px rgba(0,0,0,0.2);\r\n");
      out.write("            animation: fadeIn 0.7s ease;\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        @keyframes fadeIn {\r\n");
      out.write("            from { opacity: 0; transform: translateY(20px); }\r\n");
      out.write("            to { opacity: 1; transform: translateY(0); }\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        /* ===== ACTION BAR ===== */\r\n");
      out.write("        .action-bar {\r\n");
      out.write("            background: #f4f9ff;\r\n");
      out.write("            border-radius: 10px;\r\n");
      out.write("            padding: 15px;\r\n");
      out.write("            margin-bottom: 25px;\r\n");
      out.write("            border-left: 5px solid #009DD1;\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        .action-bar h3 {\r\n");
      out.write("            margin: 0 0 10px;\r\n");
      out.write("            color: #005f8d;\r\n");
      out.write("            text-align: center;\r\n");
      out.write("            font-size: 16px;\r\n");
      out.write("            letter-spacing: 1px;\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        .action-buttons {\r\n");
      out.write("            display: grid;\r\n");
      out.write("            grid-template-columns: 1fr 1fr;\r\n");
      out.write("            gap: 10px;\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        .action-buttons button {\r\n");
      out.write("            padding: 10px;\r\n");
      out.write("            background: #009DD1;\r\n");
      out.write("            color: white;\r\n");
      out.write("            border: none;\r\n");
      out.write("            border-radius: 6px;\r\n");
      out.write("            cursor: pointer;\r\n");
      out.write("            font-size: 13px;\r\n");
      out.write("            transition: 0.3s;\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        .action-buttons button:hover {\r\n");
      out.write("            background: #01377D;\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        .full {\r\n");
      out.write("            grid-column: span 2;\r\n");
      out.write("            background: #7a7a7a;\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        .full:hover {\r\n");
      out.write("            background: #555;\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        /* ===== DETAILS ===== */\r\n");
      out.write("        h2 {\r\n");
      out.write("            text-align: center;\r\n");
      out.write("            color: #01377D;\r\n");
      out.write("            margin-bottom: 20px;\r\n");
      out.write("            font-size: 26px;\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        .detail-box {\r\n");
      out.write("            background: #f4f9ff;\r\n");
      out.write("            padding: 14px 16px;\r\n");
      out.write("            margin-bottom: 14px;\r\n");
      out.write("            border-left: 5px solid #009DD1;\r\n");
      out.write("            border-radius: 8px;\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        .label {\r\n");
      out.write("            font-weight: bold;\r\n");
      out.write("            color: #005f8d;\r\n");
      out.write("            font-size: 13px;\r\n");
      out.write("            text-transform: uppercase;\r\n");
      out.write("        }\r\n");
      out.write("\r\n");
      out.write("        .value {\r\n");
      out.write("            font-size: 15px;\r\n");
      out.write("            color: #333;\r\n");
      out.write("            margin-top: 3px;\r\n");
      out.write("        }\r\n");
      out.write("    </style>\r\n");
      out.write("</head>\r\n");
      out.write("\r\n");
      out.write("    <body>\r\n");
      out.write("        <div class=\"card\">\r\n");
      out.write("\r\n");
      out.write("            <!-- ACTION BAR -->\r\n");
      out.write("            <div class=\"action-bar\">\r\n");
      out.write("                <h3>Actions</h3>\r\n");
      out.write("                <div class=\"action-buttons\">\r\n");
      out.write("\r\n");
      out.write("                    <form action=\"viewProfiles\" method=\"get\">\r\n");
      out.write("                        <button type=\"submit\">View All</button>\r\n");
      out.write("                    </form>\r\n");
      out.write("\r\n");
      out.write("                    <form action=\"search.jsp\" method=\"get\">\r\n");
      out.write("                        <button type=\"submit\">Search</button>\r\n");
      out.write("                    </form>\r\n");
      out.write("\r\n");
      out.write("                    <form action=\"form.html\">\r\n");
      out.write("                        <button type=\"submit\" class=\"full\">Add New Profile</button>\r\n");
      out.write("                    </form>\r\n");
      out.write("\r\n");
      out.write("                </div>\r\n");
      out.write("            </div>\r\n");
      out.write("\r\n");
      out.write("            <!-- PROFILE DETAILS -->\r\n");
      out.write("            <h2>Profile Details</h2>\r\n");
      out.write("\r\n");
      out.write("            <div class=\"detail-box\">\r\n");
      out.write("                <div class=\"label\">Name</div>\r\n");
      out.write("                <div class=\"value\">");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${name}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("</div>\r\n");
      out.write("            </div>\r\n");
      out.write("\r\n");
      out.write("            <div class=\"detail-box\">\r\n");
      out.write("                <div class=\"label\">Student ID</div>\r\n");
      out.write("                <div class=\"value\">");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${studentId}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("</div>\r\n");
      out.write("            </div>\r\n");
      out.write("\r\n");
      out.write("            <div class=\"detail-box\">\r\n");
      out.write("                <div class=\"label\">Program</div>\r\n");
      out.write("                <div class=\"value\">");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${program}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("</div>\r\n");
      out.write("            </div>\r\n");
      out.write("\r\n");
      out.write("            <div class=\"detail-box\">\r\n");
      out.write("                <div class=\"label\">Email</div>\r\n");
      out.write("                <div class=\"value\">");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${email}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("</div>\r\n");
      out.write("            </div>\r\n");
      out.write("\r\n");
      out.write("            <div class=\"detail-box\">\r\n");
      out.write("                <div class=\"label\">Hobbies</div>\r\n");
      out.write("                <div class=\"value\">");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${hobbies}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("</div>\r\n");
      out.write("            </div>\r\n");
      out.write("\r\n");
      out.write("            <div class=\"detail-box\">\r\n");
      out.write("                <div class=\"label\">Self Introduction</div>\r\n");
      out.write("                <div class=\"value\">");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${intro}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("</div>\r\n");
      out.write("            </div>\r\n");
      out.write("\r\n");
      out.write("        </div>\r\n");
      out.write("    </body>\r\n");
      out.write("</html>\r\n");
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
