<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.jobportal.model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>TalentHub - Online Job Portal</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <a href="index.jsp" class="logo">
            <span class="logo-badge">T</span> TalentHub
        </a>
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
        <div class="nav-actions">
            <a href="jobs.jsp" class="btn btn-outline">Browse Jobs</a>
            <% if (currentUser != null && "RECRUITER".equals(currentUser.getRole())) { %>
                <a href="post-job.jsp" class="btn btn-primary">Post a Job</a>
            <% } else if (currentUser == null) { %>
                <a href="recruiter-register.jsp" class="btn btn-primary">Post a Job</a>
            <% } %>
        </div>
    </nav>

    <section class="hero">
        <h1>Find your next opportunity</h1>
        <p>Explore thousands of jobs from top companies. Use filters to narrow down your search.</p>

        <form class="search-bar" action="jobs.jsp" method="get">
            <input type="text" name="keyword" placeholder="Job title or keyword">
            <input type="text" name="location" placeholder="City or remote">
            <select name="category">
                <option value="">All categories</option>
                <option value="Full-time">Full-time</option>
                <option value="Remote">Remote</option>
                <option value="Internship">Internship</option>
            </select>
            <button type="submit" class="btn btn-primary">Search</button>
        </form>
    </section>

    <section class="jobs-section">
        <h2>Featured Jobs</h2>
        <div class="jobs-grid">
            <div class="job-card">
                <h3>Java Backend Developer</h3>
                <span class="company-name">TechNova • Bengaluru, India</span>
                <div class="tags">
                    <span class="tag">Full-time</span>
                    <span class="tag">Core Java</span>
                    <span class="tag">MySQL</span>
                </div>
                <div class="job-footer">
                    <span class="salary">₹6L – ₹10L / year</span>
                    <a href="jobs.jsp" class="btn btn-outline">Apply</a>
                </div>
            </div>

            <div class="job-card">
                <h3>Frontend Web Developer</h3>
                <span class="company-name">PixelCraft • Remote</span>
                <div class="tags">
                    <span class="tag">Remote</span>
                    <span class="tag">HTML/CSS</span>
                    <span class="tag">JavaScript</span>
                </div>
                <div class="job-footer">
                    <span class="salary">₹5L – ₹8L / year</span>
                    <a href="jobs.jsp" class="btn btn-outline">Apply</a>
                </div>
            </div>
        </div>
    </section>

</body>
</html>