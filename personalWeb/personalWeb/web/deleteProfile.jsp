<%-- 
    Document   : deleteProfile
    Created on : Dec 19, 2025, 12:22:58 AM
    Author     : Admin
--%>
<%@page import="java.sql.*"%>
<%
    String idStr = request.getParameter("id");
    if(idStr != null) {
        int id = Integer.parseInt(idStr);
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/ProfileDB", "app", "app");
            PreparedStatement ps = con.prepareStatement("DELETE FROM APP.PROFILE WHERE ID = ?");
            ps.setInt(1, id);
            ps.executeUpdate();
            con.close();
        } catch(Exception e) {
            out.println(e);
        }
    }
    response.sendRedirect("viewProfiles.jsp");
%>