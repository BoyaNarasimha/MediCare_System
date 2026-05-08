<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MediCare Hospital - Login</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<!--  <body class="auth-body"> -->
<body style="
    background-image:
        linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)),
        url('images/loginbg.jpg');
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
">
<div class="auth-container">
    <div class="auth-card">
        <div class="auth-header">
            <div class="logo">🏥</div>
            <h1>MediCare Hospital</h1>
            <p>Hospital Management System</p>
        </div>

        <% if("invalid".equals(request.getParameter("error"))) { %>
            <div class="alert alert-error">❌ Invalid credentials!</div>
        <% } %>
        <% if("registered".equals(request.getParameter("success"))) { %>
            <div class="alert alert-success">✅ Registered! Please login.</div>
        <% } %>
        <% if("true".equals(request.getParameter("logout"))) { %>
            <div class="alert alert-info">👋 Logged out successfully!</div>
        <% } %>

        <form action="LoginServlet" method="post">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username"
                       placeholder="Enter username" required />
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password"
                       placeholder="Enter password" required />
            </div>
            <button type="submit" class="btn btn-primary btn-full">
                Login →
            </button>
        </form>

        <div class="auth-footer">
            <p>New patient? <a href="register.jsp">Register here</a></p>
            <p style="margin-top:8px; font-size:12px; color:#94a3b8;">
                Admin: admin/admin123 | Doctor: drrajesh/doc123
            </p>
        </div>
    </div>
</div>
</body>
</html>