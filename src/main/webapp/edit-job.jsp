<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.jobportal.dao.JobDAO, com.jobportal.model.Job, com.jobportal.model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !"RECRUITER".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    int jobId = Integer.parseInt(request.getParameter("jobId"));
    Job job = new JobDAO().getJobById(jobId);

    if (job == null || job.getRecruiterId() != currentUser.getId()) {
        response.sendRedirect("recruiter-dashboard.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Job - TalentHub</title>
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
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; font-size: 14px; font-weight: 500; margin-bottom: 6px; color: #334155; }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%; padding: 10px 12px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; font-family: inherit;
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="index.jsp" class="logo"><span class="logo-badge">T</span> TalentHub</a>
        <ul class="nav-links">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="jobs.jsp">Jobs</a></li>
            <li><a href="recruiter-dashboard.jsp">Dashboard</a></li>
            <li><span style="color:#1e3a8a; font-weight:600;">Welcome, <%= currentUser.getFullName() %></span></li>
            <li><a href="logout">Logout</a></li>
        </ul>
    </nav>

    <div class="form-container">
        <h2 style="margin-bottom: 8px; color: #0f172a;">Edit Job Posting</h2>
        <form action="edit-job" method="post">
            <input type="hidden" name="jobId" value="<%= job.getId() %>">

            <div class="form-group">
                <label>Job Title</label>
                <input type="text" name="title" required value="<%= job.getTitle() %>">
            </div>

            <div class="form-group">
                <label>Company Name</label>
                <input type="text" name="company" required value="<%= job.getCompany() %>">
            </div>

            <div class="form-group">
                <label>Location</label>
                <input type="text" name="location" required value="<%= job.getLocation() %>">
            </div>

            <div class="form-group">
                <label>Job Type</label>
                <select name="jobType" required>
                    <option value="Full-time" <%= "Full-time".equals(job.getJobType()) ? "selected" : "" %>>Full-time</option>
                    <option value="Remote" <%= "Remote".equals(job.getJobType()) ? "selected" : "" %>>Remote</option>
                    <option value="Internship" <%= "Internship".equals(job.getJobType()) ? "selected" : "" %>>Internship</option>
                </select>
            </div>

            <div class="form-group">
                <label>Salary Range</label>
                <input type="text" name="salaryRange" value="<%= job.getSalaryRange() != null ? job.getSalaryRange() : "" %>">
            </div>

            <div class="form-group">
                <label>Job Description</label>
                <textarea name="description" rows="4" required><%= job.getDescription() %></textarea>
            </div>

            <div style="display:flex; gap:12px;">
                <button type="submit" class="btn btn-primary">Save Changes</button>
                <a href="recruiter-dashboard.jsp" class="btn btn-outline">Cancel</a>
            </div>
        </form>
    </div>

</body>
</html>