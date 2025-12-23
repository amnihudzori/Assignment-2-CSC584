<%-- 
    Document   : searchResult
    Created on : Dec 19, 2025, 12:09:48 AM
    Author     : Admin
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Search Results</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: url("https://images.saymedia-content.com/.image/t_share/MTkyOTkyMzE2OTQ3MjQ0MjUz/website-background-templates.jpg") no-repeat center center fixed;
            background-size: cover;
            padding: 40px 0;
        }

        .layout {
            display: flex;
            width: 950px;
            margin: auto;
            background: rgba(255,255,255,0.95);
            border-radius: 16px;
            box-shadow: 0 0 30px rgba(0,0,0,0.25);
            overflow: hidden;
            animation: fadeIn 0.7s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .sidebar {
            width: 240px;
            background: #01377D;
            padding: 30px 20px;
            display: flex;
            flex-direction: column;
        }

        .sidebar h3 {
            color: white;
            text-align: center;
            margin-bottom: 25px;
        }

        .sidebar button {
            width: 100%;
            padding: 12px;
            background: #009DD1;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin-bottom: 12px;
            transition: 0.3s;
        }

        .sidebar button {
            width: 100%;
            padding: 14px;
            background: #009DD1;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s ease;
            margin-bottom: 15px;
            text-align: left; 
        }
        
        .sidebar .btn-secondary {
            background: #5a6268;
            margin-top: auto; /* Pushes home button to bottom */
            text-align: center;
        }

        .content {
            flex: 1;
            padding: 30px 35px;
        }

        .content h2 {
            text-align: center;
            color: #01377D;
            margin-bottom: 20px;
        }

        /* Result Table Styling */
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 8px;
            overflow: hidden;
        }

        th {
            background: #01377D;
            color: white;
            padding: 15px;
            text-align: left;
            font-size: 14px;
            text-transform: uppercase;
        }

        td {
            padding: 12px 15px;
            border-bottom: 1px solid #eee;
            color: #333;
        }

        .action-link {
            text-decoration: none;
            color: #009DD1;
            font-weight: bold;
            margin-right: 10px;
        }

        .action-link:hover {
            color: #01377D;
        }

        .no-results {
            padding: 20px;
            text-align: center;
            color: #666;
            background: #f9f9f9;
            border-radius: 8px;
        }
    </style>
</head>
<body>

<div class="layout">
    <div class="sidebar">
        <h3>Menu</h3>
        <button onclick="location.href='search.jsp'">Back to Search</button>
        <button onclick="location.href='viewProfiles.jsp'">View All Profiles</button>
        <button onclick="location.href='form.html'">Add New Profile</button>
        
        <button class="btn-secondary" onclick="location.href='index.html'">Back to Home</button>
    </div>

    <div class="content">
        <h2>Search Results</h2>
        
        <table>
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Student ID</th>
                    <th>Program</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
            <%
                String keyword = request.getParameter("keyword");
                Connection con = null;
                try {
                    // Derby connection logic
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    con = DriverManager.getConnection("jdbc:derby://localhost:1527/ProfileDB", "app", "app");

                    String sql = "SELECT * FROM APP.PROFILE WHERE NAME LIKE ? OR STUDENT_ID LIKE ?";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1, "%" + keyword + "%");
                    ps.setString(2, "%" + keyword + "%");

                    ResultSet rs = ps.executeQuery();
                    boolean found = false;

                    while(rs.next()) {
                        found = true;
            %>
                <tr>
                    <td><%= rs.getString("NAME") %></td>
                    <td><%= rs.getString("STUDENT_ID") %></td>
                    <td><%= rs.getString("PROGRAM") %></td>
                    <td>
                        <a href="editProfile.jsp?id=<%= rs.getInt("ID") %>" class="action-link">Edit</a>
                        <a href="deleteProfile.jsp?id=<%= rs.getInt("ID") %>" 
                           class="action-link" style="color: #dc3545;" 
                           onclick="return confirm('Delete this profile?')">Delete</a>
                    </td>
                </tr>
            <%
                    }
                    if(!found) {
            %>
                <tr>
                    <td colspan="4" class="no-results">No profiles found for "<%= keyword %>"</td>
                </tr>
            <%
                    }
                } catch(Exception e) {
            %>
                <tr>
                    <td colspan="4" style="color: red; padding: 20px;">Error: <%= e.getMessage() %></td>
                </tr>
            <%
                } finally {
                    if(con != null) con.close();
                }
            %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>