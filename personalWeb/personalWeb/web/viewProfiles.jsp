<%-- 
    Document   : deleteProfile
    Created on : Dec 19, 2025, 12:22:58 AM
    Author     : Admin
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Student Profiles | Management System</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: url("https://images.saymedia-content.com/.image/t_share/MTkyOTkyMzE2OTQ3MjQ0MjUz/website-background-templates.jpg") no-repeat center center fixed;
            background-size: cover;
            margin: 0;
            padding: 40px 0;
            color: #333;
        }

        .layout {
            display: flex;
            width: 1100px;
            margin: auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            overflow: hidden;
            min-height: 600px;
            animation: fadeIn 0.8s ease-out;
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
            letter-spacing: 1px;
        }

        .sidebar button {
            width: 100%;
            padding: 14px 18px;
            background: #009DD1;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 15px;
         
            font-size: 16px;     
            font-weight: 700;     
            text-align: left;      
            letter-spacing: 0.5px;
            
            display: flex;
            align-items: center;
        }

        .sidebar button:hover {
            background: #00b7ff;
            transform: translateX(5px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }

        .sidebar .btn-secondary {
            background: #5a6268;
            margin-top: auto; /* Pushes "Back to Home" to the bottom */
            text-align: center;
        }

        .sidebar .btn-secondary:hover {
            background: #495057;
        }

        /* CONTENT AREA STYLING */
        .content {
            flex: 1;
            padding: 40px;
            background: white;
        }

        .content h2 {
            color: #01377D;
            margin-bottom: 30px;
            font-size: 32px;
            border-left: 6px solid #009DD1;
            padding-left: 15px;
        }

        /* TABLE STYLING */
        .table-container {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }

        th {
            background: #f8f9fa;
            color: #01377D;
            padding: 15px;
            text-align: left;
            font-size: 13px;
            text-transform: uppercase;
            border-bottom: 2px solid #01377D;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #eee;
            font-size: 14px;
            vertical-align: middle;
        }

        tr:hover {
            background-color: #f1f7ff;
        }

        /* ACTION BUTTONS IN TABLE */
        .action-btn {
            padding: 6px 12px;
            text-decoration: none;
            color: white;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
            display: inline-block;
            transition: 0.2s;
        }

        .edit-btn { background: #28a745; }
        .edit-btn:hover { background: #218838; }

        .delete-btn { background: #dc3545; margin-left: 5px; }
        .delete-btn:hover { background: #c82333; }

        .empty-msg {
            text-align: center;
            padding: 40px;
            color: #888;
            font-style: italic;
        }
    </style>
</head>
<body>

<div class="layout">
    <div class="sidebar">
        <h3>Menu</h3>
        <button onclick="location.href='form.html'">Add New Profile</button>
        <button onclick="location.href='search.jsp'">Search Profiles</button>
        <button onclick="location.href='viewProfiles.jsp'">Refresh List</button>
        
        <button class="btn-secondary" onclick="location.href='index.html'"> Back to Home</button>
    </div>

    <div class="content">
        <h2>Student Profiles</h2>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Student ID</th>
                        <th>Program</th>
                        <th>Email</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    Connection con = null;
                    try {
                        // 1. Load Derby Client Driver
                        Class.forName("org.apache.derby.jdbc.ClientDriver");
                        
                        // 2. Connect using the URL from your Services tab
                        con = DriverManager.getConnection("jdbc:derby://localhost:1527/ProfileDB", "app", "app");

                        // 3. Query the APP schema
                        Statement st = con.createStatement();
                        ResultSet rs = st.executeQuery("SELECT * FROM APP.PROFILE");

                        boolean hasData = false;
                        while(rs.next()) {
                            hasData = true;
                %>
                    <tr>
                        <td><strong><%= rs.getString("NAME") %></strong></td>
                        <td><%= rs.getString("STUDENT_ID") %></td>
                        <td><%= rs.getString("PROGRAM") %></td>
                        <td><%= rs.getString("EMAIL") %></td>
                        <td>
                            <a href="editProfile.jsp?id=<%= rs.getInt("ID") %>" class="action-btn edit-btn">Edit</a>
                            <a href="deleteProfile.jsp?id=<%= rs.getInt("ID") %>" 
                               class="action-btn delete-btn" 
                               onclick="return confirm('Delete this profile permanently?')">Delete</a>
                        </td>
                    </tr>
                <%
                        }
                        if(!hasData) {
                %>
                    <tr>
                        <td colspan="5" class="empty-msg">No profiles found in the database.</td>
                    </tr>
                <%
                        }
                    } catch(Exception e) {
                %>
                    <tr>
                        <td colspan="5" style="color:red; padding:20px;">
                            <strong>Database Error:</strong> <%= e.getMessage() %>
                        </td>
                    </tr>
                <%
                    } finally {
                        if (con != null) con.close();
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>