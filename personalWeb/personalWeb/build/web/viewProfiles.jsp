<%-- 
    Document   : deleteProfile
    Created on : Dec 19, 2025, 12:22:58 AM
    Author     : Admin
--%>
<%@page import="model.ProfileBean, java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Profiles</title>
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
        }
        .sidebar {
            width: 240px;
            background: #01377D;
            padding: 30px 20px;
            display: flex;
            flex-direction: column;
        }
        .sidebar h3 { color: white; text-align: center; margin-bottom: 25px; }
        .sidebar button {
            width: 100%;
            padding: 14px 18px;
            background: #009DD1;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            margin-bottom: 15px;
            font-weight: 700;
            text-align: left;
        }
        .sidebar button:hover { background: #00b7ff; transform: translateX(5px); }
        .content { flex: 1; padding: 40px; background: white; }
        .content h2 { color: #01377D; border-left: 6px solid #009DD1; padding-left: 15px; margin-bottom: 30px; }

        /* --- SEARCH BOX STYLING --- */
        .search-container {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            border: 1px solid #dee2e6;
        }
        .search-form { display: flex; gap: 10px; }
        .search-input {
            flex: 1;
            padding: 12px;
            border: 1px solid #ced4da;
            border-radius: 6px;
            font-size: 14px;
        }
        .search-btn {
            background: #01377D;
            color: white;
            padding: 10px 25px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }
        .reset-btn { background: #6c757d; text-decoration: none; color: white; padding: 10px 20px; border-radius: 6px; font-size: 14px; }

        table { width: 100%; border-collapse: collapse; }
        th { background: #f8f9fa; color: #01377D; padding: 15px; text-align: left; border-bottom: 2px solid #01377D; }
        td { padding: 15px; border-bottom: 1px solid #eee; }
        .action-btn { padding: 6px 12px; color: white; border-radius: 4px; text-decoration: none; font-size: 12px; font-weight: bold; }
        .edit-btn { background: #28a745; }
        .delete-btn { background: #dc3545; margin-left: 5px; }
    </style>
</head>
<body>
<div class="layout">
    <div class="sidebar">
        <h3>Menu</h3>
        <button onclick="location.href='index.html'">Back to Homepage</button>
        <button onclick="location.href='form.html'">Add New Profile</button>
    </div>

    <div class="content">
        <h2>Profile Management</h2>

        <div class="search-container">
            <form action="searchProfile" method="get" class="search-form">
                <input type="text" name="keyword" class="search-input" placeholder="Search by Name or ID..." 
                       value="<%= request.getAttribute("query") != null ? request.getAttribute("query") : "" %>">
                <button type="submit" class="search-btn">SEARCH</button>
                <% if(request.getAttribute("query") != null) { %>
                    <a href="viewProfiles" class="reset-btn">RESET</a>
                <% } %>
            </form>
        </div>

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
                List<ProfileBean> list = (List<ProfileBean>) request.getAttribute("results");
                if (list == null) {
                    list = (List<ProfileBean>) request.getAttribute("profileList");
                }

                if(list != null && !list.isEmpty()) {
                    for(ProfileBean p : list) {
            %>
                <tr>
                    <td><%= p.getName() %></td>
                    <td><%= p.getStudentId() %></td>
                    <td><%= p.getProgram() %></td>
                    <td>
                        <a href="updateProfile?id=<%= p.getId() %>" class="action-btn edit-btn">Edit</a>
                        <a href="deleteProfile?id=<%= p.getId() %>" class="action-btn delete-btn" onclick="return confirm('Delete this profile?')">Delete</a>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr><td colspan="4" style="text-align:center; padding: 20px; color: #888;">No profiles found.</td></tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>