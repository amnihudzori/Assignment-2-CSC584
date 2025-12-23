<%-- 
    Document   : search
    Created on : Dec 19, 2025, 12:09:11 AM
    Author     : Admin
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Search Profile</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: url("https://images.saymedia-content.com/.image/t_share/MTkyOTkyMzE2OTQ3MjQ0MjUz/website-background-templates.jpg") no-repeat center center fixed;
            background-size: cover;
            padding: 40px 0;
            margin: 0;
        }

        /* MAIN LAYOUT (Matches profile.jsp and viewProfiles.jsp) */
        .layout {
            display: flex;
            width: 1000px;
            margin: auto;
            background: rgba(255,255,255,0.95);
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            overflow: hidden;
            min-height: 500px;
            animation: fadeIn 0.7s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* SIDEBAR (Updated to match View All Profiles exactly) */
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

        .sidebar button:hover {
            background: #00b7ff;
            transform: translateX(5px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }

        .sidebar .btn-secondary {
            background: #5a6268;
            margin-top: auto; /* Pushes home button to bottom */
            text-align: center;
        }

        /* CONTENT AREA */
        .content {
            flex: 1;
            padding: 40px;
        }

        .content h2 {
            color: #01377D;
            margin-bottom: 30px;
            font-size: 32px;
            border-left: 6px solid #009DD1;
            padding-left: 15px;
        }

        .search-box {
            background: #f4f9ff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
            border: 1px solid #e0e0e0;
        }

        .search-box label {
            font-weight: bold;
            color: #005f8d;
            font-size: 14px;
            text-transform: uppercase;
            display: block;
            margin-bottom: 10px;
        }

        input[type="text"] {
            width: 100%;
            padding: 12px;
            border-radius: 6px;
            border: 1px solid #ddd;
            font-size: 16px;
            box-sizing: border-box;
            margin-bottom: 20px;
        }

        .search-btn {
            width: 100%;
            padding: 14px;
            background: #01377D;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            transition: 0.3s;
        }

        .search-btn:hover {
            background: #009DD1;
        }
    </style>
</head>
<body>

<div class="layout">
    <div class="sidebar">
        <h3>Menu</h3>
        <button onclick="location.href='viewProfiles.jsp'"> View All Profiles</button>
        <button onclick="location.href='form.html'">Add New Profile</button>
        <button onclick="location.href='search.jsp'">Refresh Search</button>
        
        <button class="btn-secondary" onclick="location.href='index.html'">Back to Home</button>
    </div>

    <div class="content">
        <h2>Find a Profile</h2>
        
        <div class="search-box">
            <form action="searchResult.jsp" method="get">
                <label for="keyword">Search by Name or Student ID</label>
                <input type="text" id="keyword" name="keyword" placeholder="E.g. Ali or 2023123456" required>
                
                <button type="submit" class="search-btn">Search</button>
            </form>
        </div>
    </div>
</div>

</body>
</html>