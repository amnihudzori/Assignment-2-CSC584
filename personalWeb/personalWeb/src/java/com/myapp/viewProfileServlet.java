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

@WebServlet("/viewProfiles")
public class viewProfileServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<ProfileBean> list = new ArrayList<>();
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            try (Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/ProfileDB", "app", "app")) {
                ResultSet rs = con.createStatement().executeQuery("SELECT * FROM APP.PROFILE");
                while (rs.next()) {
                    ProfileBean p = new ProfileBean();
                    p.setId(rs.getInt("ID"));
                    p.setName(rs.getString("NAME"));
                    p.setStudentId(rs.getString("STUDENT_ID"));
                    p.setProgram(rs.getString("PROGRAM"));
                    list.add(p);
                }
            }
            request.setAttribute("profileList", list);
            request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);
        } catch (Exception e) { e.printStackTrace(); }
    }
}