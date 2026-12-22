<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.jobportal.model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !"RECRUITER".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Post a Job - TalentHub</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .form-container {
            max-width: 560px;
            margin: 40px auto;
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
        .form-group input, .form-group select, .form-group textarea {
            width: 100%; padding: 10px 12px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; font-family: inherit;
        }
        .error-msg { color: #dc2626; background: #fee2e2; padding: 10px; border-radius: 8px; margin-bottom: 16px; font-size: 13px; }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="index.jsp" class="logo"><span class="logo-badge">T</span> TalentHub</a>
      <ul class="nav-links">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="jobs.jsp">Jobs</a></li>
            <% if (currentUser == null) { %>
                <li><a href="login.jsp">Login</a></li>
                <li><a href="register.jsp">Register</a></li>
            <% } else { %>
                <% if ("RECRUITER".equals(currentUser.getRole())) { %>
                    <li><a href="recruiter-dashboard.jsp">Dashboard</a></li>
                <% } else { %>
                    <li><a href="my-applications.jsp">My Applications</a></li>
                <% } %>
                <li><span style="color:#1e3a8a; font-weight:600;">Welcome, <%= currentUser.getFullName() %></span></li>
                <li><a href="logout">Logout</a></li>
            <% } %>
        </ul>
    </nav>

    <div class="form-container">
        <h2>Post a New Job</h2>
        <p>Publish a job opening to reach candidates on TalentHub.</p>

        <% if ("failed".equals(request.getParameter("error"))) { %>
            <div class="error-msg">Could not post the job. Please try again.</div>
        <% } %>

        <form action="post-job" method="post">
            <div class="form-group">
                <label>Job Title</label>
                <input type="text" name="title" required placeholder="e.g. Junior Java Developer">
            </div>

            <div class="form-group">
                <label>Company Name</label>
                <input type="text" name="company" required value="<%= currentUser.getCompanyName() != null ? currentUser.getCompanyName() : "" %>" placeholder="e.g. TechNova">
            </div>

            <div class="form-group">
                <label>Location</label>
                <input type="text" name="location" required placeholder="e.g. Bengaluru or Remote">
            </div>

            <div class="form-group">
                <label>Job Type</label>
                <select name="jobType" required>
                    <option value="Full-time">Full-time</option>
                    <option value="Remote">Remote</option>
                    <option value="Internship">Internship</option>
                </select>
            </div>

            <div class="form-group">
                <label>Salary Range</label>
                <input type="text" name="salaryRange" placeholder="e.g. ₹4L – ₹7L / year">
            </div>

            <div class="form-group">
                <label>Job Description</label>
                <textarea name="description" rows="4" required placeholder="Describe the role, responsibilities, and skills needed..."></textarea>
            </div>

            <button type="submit" class="btn btn-primary" style="width:100%; padding:12px;">Publish Job</button>
        </form>
    </div>

</body>
</html>