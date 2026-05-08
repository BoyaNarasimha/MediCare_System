<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MediCare - Register</title>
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
<div class="auth-container" style="max-width:520px;">
    <div class="auth-card">
        <div class="auth-header">
            <div class="logo">🏥</div>
            <h1>Patient Registration</h1>
            <p>Create your account</p>
        </div>

        <% if("exists".equals(request.getParameter("error"))) { %>
            <div class="alert alert-error">❌ Username already exists!</div>
        <% } %>

        <form action="RegisterServlet" method="post"
              onsubmit="return validateForm()">
            <div class="form-row">
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="fullName"
                           id="fullName" placeholder="Full name" required />
                </div>
                <div class="form-group">
                    <label>Age</label>
                    <input type="number" name="age"
                           placeholder="Age" min="1" max="120" required />
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Gender</label>
                    <select name="gender" required>
                        <option value="">Select</option>
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                        <option value="Other">Other</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Blood Group</label>
                    <select name="bloodGroup" required>
                        <option value="">Select</option>
                        <option value="A+">A+</option>
                        <option value="A-">A-</option>
                        <option value="B+">B+</option>
                        <option value="B-">B-</option>
                        <option value="O+">O+</option>
                        <option value="O-">O-</option>
                        <option value="AB+">AB+</option>
                        <option value="AB-">AB-</option>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Phone</label>
                    <input type="text" name="phone"
                           placeholder="Phone number" required />
                </div>
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email"
                           placeholder="Email" required />
                </div>
            </div>
            <div class="form-group">
                <label>Address</label>
                <input type="text" name="address"
                       placeholder="Full address" required />
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Username</label>
                    <input type="text" name="username"
                           id="username" placeholder="Choose username" required />
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password"
                           id="password" placeholder="Password" required />
                </div>
            </div>
            <div class="form-group">
                <label>Confirm Password</label>
                <input type="password" id="confirmPassword"
                       placeholder="Confirm password" required />
            </div>
            <button type="submit" class="btn btn-primary btn-full">
                Register →
            </button>
        </form>

        <div class="auth-footer">
            <p>Already registered? <a href="login.jsp">Login here</a></p>
        </div>
    </div>
</div>
<script src="js/validation.js"></script>
</body>
</html>