/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.myapp;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import model.ProfileBean;

@WebServlet("/updateProfile")
public class updateProfileServlet extends HttpServlet {
   
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect("viewProfiles");
            return;
        }

        int id = Integer.parseInt(idParam);
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            try (Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/ProfileDB", "app", "app")) {
                PreparedStatement ps = con.prepareStatement("SELECT * FROM APP.PROFILE WHERE ID = ?");
                ps.setInt(1, id);
                ResultSet rs = ps.executeQuery();
                
                if (rs.next()) {
                    ProfileBean p = new ProfileBean();
                    p.setId(rs.getInt("ID"));
                    p.setName(rs.getString("NAME"));
                    p.setStudentId(rs.getString("STUDENT_ID"));
                    p.setProgram(rs.getString("PROGRAM"));
                    p.setEmail(rs.getString("EMAIL"));   
                    p.setHobbies(rs.getString("HOBBIES")); 
                    p.setIntro(rs.getString("INTRO"));
                    
                    request.setAttribute("profile", p);
                    request.getRequestDispatcher("editProfile.jsp").forward(request, response);
                }
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
            response.sendRedirect("viewProfiles");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            try (Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/ProfileDB", "app", "app")) {
                
                String sql = "UPDATE APP.PROFILE SET NAME=?, STUDENT_ID=?, PROGRAM=?, EMAIL=?, HOBBIES=?, INTRO=? WHERE ID=?";
                PreparedStatement ps = con.prepareStatement(sql);
                
                ps.setString(1, request.getParameter("name"));
                ps.setString(2, request.getParameter("studentId"));
                ps.setString(3, request.getParameter("program"));
                ps.setString(4, request.getParameter("email"));   
                ps.setString(5, request.getParameter("hobbies")); 
                ps.setString(6, request.getParameter("intro"));   
                ps.setInt(7, Integer.parseInt(request.getParameter("id")));
                
                ps.executeUpdate();
                
                // Redirect back to the list to see the changes
                response.sendRedirect("viewProfiles");
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
            response.getWriter().println("Error updating profile: " + e.getMessage());
        }
    }
}