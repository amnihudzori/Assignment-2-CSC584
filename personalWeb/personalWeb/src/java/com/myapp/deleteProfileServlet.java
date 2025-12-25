/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.myapp;

import java.io.IOException;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/deleteProfile")
public class deleteProfileServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
       try {
           Class.forName("org.apache.derby.jdbc.ClientDriver");
            try (Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/ProfileDB", "app", "app")) {
                PreparedStatement ps = con.prepareStatement("DELETE FROM APP.PROFILE WHERE ID = ?");
                ps.setInt(1, id);
                ps.executeUpdate();
            } catch (Exception e) { e.printStackTrace(); }    
       } catch (ClassNotFoundException ex) {
            Logger.getLogger(deleteProfileServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
        response.sendRedirect("viewProfiles");
    }
}