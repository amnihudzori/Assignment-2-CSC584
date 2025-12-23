<%-- 
    Document   : editProfile
    Created on : Dec 19, 2025, 12:21:57 AM
    Author     : Admin
--%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Student Profile</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: url("https://images.saymedia-content.com/.image/t_share/MTkyOTkyMzE2OTQ3MjQ0MjUz/website-background-templates.jpg") no-repeat center center fixed;
            background-size: cover;
            padding: 40px 0;
            margin: 0;
        }

        .layout {
            display: flex;
            width: 900px;
            margin: auto;
            background: rgba(255,255,255,0.95);
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.25);
            overflow: hidden;
            animation: fadeIn 0.7s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* SIDEBAR (Matches your theme) */
        .sidebar {
            width: 220px;
            background: #01377D;
            padding: 25px 15px;
            display: flex;
            flex-direction: column;
        }

        .sidebar h3 {
            color: white;
            text-align: center;
            margin-bottom: 25px;
            letter-spacing: 1px;
            font-size: 18px;
        }

        .sidebar button {
            width: 100%;
            padding: 12px;
            background: #009DD1;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 13px;
            transition: 0.3s;
            margin-bottom: 12px;
        }

        .sidebar button:hover {
            background: #00b7ff;
            transform: translateX(4px);
        }

        /* CONTENT AREA */
        .content {
            flex: 1;
            padding: 30px 40px;
        }

        .content h2 {
            color: #01377D;
            margin-bottom: 20px;
            font-size: 26px;
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 10px;
        }

        /* FORM STYLING */
        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            color: #555;
            margin-bottom: 5px;
            font-size: 14px;
        }

        .form-group input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 15px;
            background: #fdfdfd;
        }

        .form-group input:focus {
            border-color: #009DD1;
            outline: none;
            box-shadow: 0 0 5px rgba(0,157,209,0.2);
        }

        .update-btn {
            width: 100%;
            padding: 14px;
            background: #28a745; /* Green for Update/Success */
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            margin-top: 10px;
            transition: 0.3s;
        }

        .update-btn:hover {
            background: #218838;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>

<div class="layout">
    <div class="sidebar">
        <h3>OPTIONS</h3>
        <button onclick="location.href='viewProfiles.jsp'">View All Profiles</button>
        <button onclick="location.href='search.jsp'">Search Profile</button>
        <button onclick="location.href='index.html'" style="background: #7a7a7a; margin-top: auto;">Home</button>
    </div>

    <div class="content">
        <h2>Edit Student Profile</h2>
        
        <%
            String idParam = request.getParameter("id");
            if(idParam != null) {
                int id = Integer.parseInt(idParam);
                Connection con = null;
                try {
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    con = DriverManager.getConnection("jdbc:derby://localhost:1527/ProfileDB", "app", "app");
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM APP.PROFILE WHERE ID=?");
                    ps.setInt(1, id);
                    ResultSet rs = ps.executeQuery();
                    
                    if(rs.next()) {
        %>
            <form action="updateProfile.jsp" method="post">
                <input type="hidden" name="id" value="<%= id %>">
                
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name" value="<%= rs.getString("NAME") %>" required>
                </div>

                <div class="form-group">
                    <label>Student ID</label>
                    <input type="text" name="studentId" value="<%= rs.getString("STUDENT_ID") %>" required>
                </div>

                <div class="form-group">
                    <label>Program / Faculty</label>
                    <input type="text" name="program" value="<%= rs.getString("PROGRAM") %>">
                </div>

                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" value="<%= rs.getString("EMAIL") %>">
                </div>

                <div class="form-group">
                    <label>Hobbies</label>
                    <input type="text" name="hobbies" value="<%= rs.getString("HOBBIES") %>">
                </div>

                <button type="submit" class="update-btn">Save Changes</button>
            </form>
        <%
                    }
                } catch(Exception e) {
                    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
                } finally {
                    if(con != null) con.close();
                }
            }
        %>
    </div>
</div>

</body>
</html>