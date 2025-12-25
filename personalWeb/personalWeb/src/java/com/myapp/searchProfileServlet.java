/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.myapp;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import model.ProfileBean;

@WebServlet("/searchProfile")
public class searchProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");
        List<ProfileBean> searchResults = new ArrayList<>();

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            try (Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/ProfileDB", "app", "app")) {
                
                String sql = "SELECT * FROM APP.PROFILE WHERE NAME LIKE ? OR STUDENT_ID LIKE ?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, "%" + keyword + "%");
                ps.setString(2, "%" + keyword + "%");

                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    ProfileBean p = new ProfileBean();
                    p.setId(rs.getInt("ID"));
                    p.setName(rs.getString("NAME"));
                    p.setStudentId(rs.getString("STUDENT_ID"));
                    p.setProgram(rs.getString("PROGRAM"));
                    searchResults.add(p);
                }
            }
            
            request.setAttribute("results", searchResults);
            request.setAttribute("query", keyword);
            // Forward to the shared View Profiles JSP
            request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewProfiles");
        }
    }
}