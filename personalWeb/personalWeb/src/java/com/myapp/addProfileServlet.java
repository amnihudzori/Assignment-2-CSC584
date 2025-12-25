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

@WebServlet("/addProfile")
public class addProfileServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            try (Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/ProfileDB", "app", "app")) {
                String sql = "INSERT INTO APP.PROFILE (NAME, STUDENT_ID, PROGRAM, EMAIL, HOBBIES, INTRO) VALUES (?,?,?,?,?,?)";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, request.getParameter("name"));
                ps.setString(2, request.getParameter("studentId"));
                ps.setString(3, request.getParameter("program"));
                ps.setString(4, request.getParameter("email"));
                ps.setString(5, request.getParameter("hobbies"));
                ps.setString(6, request.getParameter("intro"));
                ps.executeUpdate();
            }
            response.sendRedirect("viewProfiles"); 
        } catch (Exception e) { e.printStackTrace(); }
    }
}