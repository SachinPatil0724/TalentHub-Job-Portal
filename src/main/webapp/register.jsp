<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - TalentHub</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .form-container {
            max-width: 440px;
            margin: 50px auto;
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
        .form-group input, .form-group select {
            width: 100%; padding: 10px 12px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px;
        }
        .full-btn { width: 100%; padding: 12px; font-size: 15px; margin-top: 8px; }
        .error-msg { color: #dc2626; background: #fee2e2; padding: 10px; border-radius: 8px; margin-bottom: 16px; font-size: 13px; }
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
        <h2>Create an Account</h2>
        <p>Join TalentHub to find or post jobs.</p>

        <% if ("failed".equals(request.getParameter("error"))) { %>
            <div class="error-msg">Registration failed. Email may already exist.</div>
        <% } %>

        <form action="register" method="post">
            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="fullName" required placeholder="Enter your full name">
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" required placeholder="Enter your email">
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" required placeholder="Create a password">
            </div>

            <div class="form-group">
                <label>Register As</label>
                <select name="role" id="role" onchange="toggleCompany()">
                    <option value="JOB_SEEKER">Job Seeker</option>
                    <option value="RECRUITER">Recruiter</option>
                </select>
            </div>

            <div class="form-group" id="companyGroup" style="display:none;">
                <label>Company Name</label>
                <input type="text" name="companyName" placeholder="Your company name">
            </div>

            <button type="submit" class="btn btn-primary full-btn">Register</button>
        </form>
    </div>

    <script>
        function toggleCompany() {
            const role = document.getElementById("role").value;
            document.getElementById("companyGroup").style.display = (role === "RECRUITER") ? "block" : "none";
        }
    </script>
</body>
</html>