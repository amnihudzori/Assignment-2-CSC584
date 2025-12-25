<%-- 
    Document   : editProfile
    Created on : Dec 19, 2025, 12:21:57 AM
    Author     : Admin
--%>
<%@page import="model.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile</title>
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
            display: flex;
            align-items: center;
        }

        .sidebar button:hover {
            background: #00b7ff;
            transform: translateX(5px);
        }

        .content {
            flex: 1;
            padding: 40px;
            background: white;
        }

        .content h2 {
            color: #01377D;
            margin-bottom: 30px;
            font-size: 28px;
            border-left: 6px solid #009DD1;
            padding-left: 15px;
        }

        form {
            display: flex;
            flex-direction: column;
            max-width: 600px; 
        }

        label {
            font-weight: bold;
            margin-bottom: 8px;
            color: #555;
            font-size: 14px;
        }

        input[type="text"], 
        input[type="email"], 
        textarea {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 15px;
            font-family: inherit;
            box-sizing: border-box; 
        }

        input:focus, textarea:focus {
            outline: none;
            border-color: #009DD1;
            box-shadow: 0 0 5px rgba(0, 157, 209, 0.2);
        }

        textarea {
            height: 100px;
            resize: vertical;
        }

        .save-btn {
            background: #28a745;
            color: white;
            padding: 15px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
            margin-top: 10px;
            width: 200px; 
        }

        .save-btn:hover {
            background: #218838;
        }
    </style>
</head>
<body>
    <div class="layout">
        <div class="sidebar">
            <h3>Menu</h3>
            <button onclick="location.href='viewProfiles'">Back to List</button>
        </div>

        <div class="content">
            <% 
                ProfileBean p = (ProfileBean) request.getAttribute("profile"); 
                if (p == null) p = new ProfileBean(); 
            %>
            <h2>Edit Profile: <%= p.getName() != null ? p.getName() : "New User" %></h2>

            <form action="updateProfile" method="post">
                <input type="hidden" name="id" value="<%= p.getId() %>">

                <label>Full Name</label>
                <input type="text" name="name" value="<%= p.getName() != null ? p.getName() : "" %>" required>

                <label>Student ID</label>
                <input type="text" name="studentId" value="<%= p.getStudentId() != null ? p.getStudentId() : "" %>" required>

                <label>Program</label>
                <input type="text" name="program" value="<%= p.getProgram() != null ? p.getProgram() : "" %>" required>

                <label>Email</label>
                <input type="email" name="email" value="<%= p.getEmail() != null ? p.getEmail() : "" %>">

                <label>Hobbies</label>
                <input type="text" name="hobbies" value="<%= p.getHobbies() != null ? p.getHobbies() : "" %>">

                <label>Introduction / Biography</label>
                <textarea name="intro"><%= p.getIntro() != null ? p.getIntro() : "" %></textarea>

                <button type="submit" class="save-btn">SAVE CHANGES</button>
            </form>
        </div>
    </div>
</body>
</html>