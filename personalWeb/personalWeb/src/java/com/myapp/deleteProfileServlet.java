/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.myapp;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/deleteProfile")
public class deleteProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        try {
            InitialContext ctx = new InitialContext();
            DataSource ds = (DataSource) ctx.lookup("jdbc/studentDB");
            try (Connection con = ds.getConnection()) {
                PreparedStatement ps =
                        con.prepareStatement("DELETE FROM profile WHERE student_id=?");
                ps.setString(1, id);
                ps.executeUpdate();
            }

            } catch (SQLException | NamingException e) {
        }

        response.sendRedirect("viewProfiles");
    }
}
