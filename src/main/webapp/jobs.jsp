<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, com.jobportal.dao.JobDAO, com.jobportal.model.Job, com.jobportal.model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    String keyword = request.getParameter("keyword");
    String location = request.getParameter("location");
    String category = request.getParameter("category");

    JobDAO jobDAO = new JobDAO();
    List<Job> jobs = jobDAO.searchJobs(keyword, location, category);
    String msg = request.getParameter("msg");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Browse Jobs - TalentHub</title>
    <link rel="stylesheet" href="css/style.css">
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
        <div class="nav-actions">
            <% if (currentUser != null && "RECRUITER".equals(currentUser.getRole())) { %>
                <a href="post-job.jsp" class="btn btn-primary">Post a Job</a>
            <% } %>
        </div>
    </nav>

    <section class="hero" style="padding: 36px 8% 24px;">
        <h2 style="font-size: 28px; margin-bottom: 16px;">Browse Jobs</h2>
        <form class="search-bar" action="jobs.jsp" method="get">
            <input type="text" name="keyword" value="<%= keyword != null ? keyword : "" %>" placeholder="Job title or keyword">
            <input type="text" name="location" value="<%= location != null ? location : "" %>" placeholder="City or remote">
            <select name="category">
                <option value="">All categories</option>
                <option value="Full-time" <%= "Full-time".equals(category) ? "selected" : "" %>>Full-time</option>
                <option value="Remote" <%= "Remote".equals(category) ? "selected" : "" %>>Remote</option>
                <option value="Internship" <%= "Internship".equals(category) ? "selected" : "" %>>Internship</option>
            </select>
            <button type="submit" class="btn btn-primary">Search</button>
        </form>
    </section>

    <section class="jobs-section">
        <% if ("applied".equals(msg)) { %>
            <div style="background:#dcfce7; color:#15803d; padding:12px 16px; border-radius:8px; margin-bottom:16px; font-weight:500;">
                Application submitted successfully!
            </div>
        <% } else if ("already".equals(msg)) { %>
            <div style="background:#fef9c3; color:#854d0e; padding:12px 16px; border-radius:8px; margin-bottom:16px; font-weight:500;">
                You have already applied for this job.
            </div>
        <% } else if ("error".equals(msg)) { %>
            <div style="background:#fee2e2; color:#dc2626; padding:12px 16px; border-radius:8px; margin-bottom:16px; font-weight:500;">
                Could not submit application. Please try again.
            </div>
        <% } %>

        <h2><%= jobs.size() %> Job<%= jobs.size() == 1 ? "" : "s" %> Found</h2>
        <div class="jobs-grid">
            <% if (jobs.isEmpty()) { %>
                <p style="color:#64748b;">No jobs found matching your search. Check back later or try different filters.</p>
            <% } else {
                for (Job job : jobs) { %>
                <div class="job-card">
                    <h3><%= job.getTitle() %></h3>
                    <span class="company-name"><%= job.getCompany() %> • <%= job.getLocation() %></span>
                    <div class="tags">
                        <span class="tag"><%= job.getJobType() %></span>
                    </div>
                    <p style="font-size:14px; color:#475569;"><%= job.getDescription() %></p>
                    <div class="job-footer">
                        <span class="salary"><%= job.getSalaryRange() != null ? job.getSalaryRange() : "Salary not specified" %></span>
          <% if (currentUser == null || !"RECRUITER".equals(currentUser.getRole())) { %>
    <a href="apply-job.jsp?jobId=<%= job.getId() %>" class="btn btn-outline">Apply</a>
<% } %>                  </div>
                </div>
            <%  }
               } %>
        </div>
    </section>

</body>
</html>