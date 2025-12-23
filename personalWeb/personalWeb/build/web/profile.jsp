<%-- 
    Document   : deleteProfile
    Created on : Dec 19, 2025, 12:22:58 AM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Profile Output</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: url("https://images.saymedia-content.com/.image/t_share/MTkyOTkyMzE2OTQ3MjQ0MjUz/website-background-templates.jpg") no-repeat center center fixed;
            background-size: cover;
            padding: 40px 0;
        }

        /* MAIN LAYOUT */
        .layout {
            display: flex;
            width: 900px;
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

        /* SIDEBAR */
        .sidebar {
            width: 220px;
            background: #01377D;
            padding: 25px 15px;
        }

        .sidebar h3 {
            color: white;
            text-align: center;
            margin-bottom: 25px;
            letter-spacing: 1px;
        }

        .sidebar form {
            margin-bottom: 12px;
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
        }

        .sidebar button:hover {
            background: #00b7ff;
            transform: translateX(4px);
        }

        .sidebar .secondary {
            background: #7a7a7a;
        }

        .sidebar .secondary:hover {
            background: #555;
        }

        /* CONTENT */
        .content {
            flex: 1;
            padding: 30px 35px;
        }

        .content h2 {
            text-align: center;
            color: #01377D;
            margin-bottom: 25px;
            font-size: 28px;
        }

        .detail-box {
            background: #f4f9ff;
            padding: 15px 18px;
            margin-bottom: 15px;
            border-left: 5px solid #009DD1;
            border-radius: 8px;
        }

        .label {
            font-weight: bold;
            color: #005f8d;
            font-size: 14px;
            text-transform: uppercase;
        }

        .value {
            font-size: 16px;
            color: #333;
            margin-top: 3px;
        }
    </style>
</head>

<body>

<div class="layout">

    <!-- Menu -->
    <div class="sidebar">
        <h3>Menu</h3>

        <form action="viewProfiles" method="get">
            <button type="submit">View All Profiles</button>
        </form>

        <form action="search.jsp" method="get">
            <button type="submit">Search Profile</button>
        </form>

        <form action="form.html">
            <button type="submit">Add New Profile</button>
        </form>
        
        <form action="deleteProfile.jsp">
            <button type="submit">Delete Profile</button>
        </form>  
    </div>

    <!-- content -->
    <div class="content">
        <h2>Profile Details</h2>

        <div class="detail-box">
            <div class="label">Name</div>
            <div class="value">${name}</div>
        </div>

        <div class="detail-box">
            <div class="label">Student ID</div>
            <div class="value">${studentId}</div>
        </div>

        <div class="detail-box">
            <div class="label">Program</div>
            <div class="value">${program}</div>
        </div>

        <div class="detail-box">
            <div class="label">Email</div>
            <div class="value">${email}</div>
        </div>

        <div class="detail-box">
            <div class="label">Hobbies</div>
            <div class="value">${hobbies}</div>
        </div>

        <div class="detail-box">
            <div class="label">Self Introduction</div>
            <div class="value">${intro}</div>
        </div>
    </div>

</div>

</body>
</html>
