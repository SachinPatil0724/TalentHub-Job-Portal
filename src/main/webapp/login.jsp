<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - TalentHub</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .form-container {
            max-width: 440px;
            margin: 60px auto;
            background: #ffffff;
            padding: 32px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(15, 23, 42, 0.08);
            border: 1px solid #e2e8f0;
        }
        .form-container h2 { margin-bottom: 8px; color: #0f172a; }
        .form-container p { color: #64748b; font-size: 14px; margin-bottom: 20px; }
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; font-size: 14px; font-weight: 500; margin-bottom: 6px; color: #334155; }
        .form-group input {
            width: 100%; padding: 10px 12px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px;
        }
        .full-btn { width: 100%; padding: 12px; font-size: 15px; margin-top: 8px; }
        .error-msg { color: #dc2626; background: #fee2e2; padding: 10px; border-radius: 8px; margin-bottom: 16px; font-size: 13px; }
        .success-msg { color: #15803d; background: #dcfce7; padding: 10px; border-radius: 8px; margin-bottom: 16px; font-size: 13px; }
        .form-footer { text-align: center; margin-top: 16px; font-size: 14px; color: #64748b; }
        .form-footer a { color: #1e3a8a; font-weight: 600; text-decoration: none; }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="index.jsp" class="logo"><span class="logo-badge">T</span> TalentHub</a>
        <ul class="nav-links">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="jobs.jsp">Jobs</a></li>
            <li><a href="login.jsp">Login</a></li>
            <li><a href="register.jsp">Register</a></li>
        </ul>
    </nav>

    <div class="form-container">
        <h2>Welcome Back</h2>
        <p>Log in to your TalentHub account.</p>

        <% if ("registered".equals(request.getParameter("msg"))) { %>
            <div class="success-msg">Account created! Please log in.</div>
        <% } %>

        <% if ("invalid".equals(request.getParameter("error"))) { %>
            <div class="error-msg">Invalid email or password.</div>
        <% } %>

        <form action="login" method="post">
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" required placeholder="Enter your email">
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" required placeholder="Enter your password">
            </div>

            <button type="submit" class="btn btn-primary full-btn">Login</button>
        </form>

        <div class="form-footer">
            Don't have an account? <a href="register.jsp">Register</a>
        </div>
    </div>

</body>
</html>