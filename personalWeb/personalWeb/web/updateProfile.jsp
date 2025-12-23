<%-- 
    Document   : updateProfile
    Created on : Dec 19, 2025, 12:22:37 AM
    Author     : Admin
--%>

<%@page import="java.sql.*"%>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    String name = request.getParameter("name");
    String sid = request.getParameter("studentId");
    String prog = request.getParameter("program");
    String email = request.getParameter("email");
    String hobbies = request.getParameter("hobbies");

    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/ProfileDB", "app", "app");
        String sql = "UPDATE APP.PROFILE SET NAME=?, STUDENT_ID=?, PROGRAM=?, EMAIL=?, HOBBIES=? WHERE ID=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, name);
        ps.setString(2, sid);
        ps.setString(3, prog);
        ps.setString(4, email);
        ps.setString(5, hobbies);
        ps.setInt(6, id);
        ps.executeUpdate();
        con.close();
        response.sendRedirect("viewProfiles.jsp");
    } catch(Exception e) { out.println(e); }
%>