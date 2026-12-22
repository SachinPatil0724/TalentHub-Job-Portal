<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.jobportal.dao.JobDAO, com.jobportal.model.Job, com.jobportal.model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String jobIdParam = request.getParameter("jobId");
    if (jobIdParam == null || jobIdParam.isEmpty()) {
        response.sendRedirect("jobs.jsp");
        return;
    }

    int jobId = Integer.parseInt(jobIdParam);
    JobDAO jobDAO = new JobDAO();
    Job job = jobDAO.getJobById(jobId);

    if (job == null) {
        response.sendRedirect("jobs.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Apply for <%= job.getTitle() %> - TalentHub</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .apply-wrapper {
            max-width: 760px;
            margin: 40px auto;
            padding: 0 20px;
        }
        .apply-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 28px;
            margin-bottom: 24px;
            box-shadow: 0 4px 20px rgba(15, 23, 42, 0.06);
        }
        .apply-card h2 { color: #0f172a; margin-bottom: 6px; }
        .apply-card h3 { color: #0f172a; margin: 18px 0 8px; font-size: 16px; }
        .apply-card ul { margin-left: 20px; color: #475569; font-size: 14px; line-height: 1.7; }
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; font-size: 14px; font-weight: 500; margin-bottom: 6px; color: #334155; }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%; padding: 10px 12px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; font-family: inherit;
        }
        .form-actions { display: flex; gap: 12px; margin-top: 12px; }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="index.jsp" class="logo"><span class="logo-badge">T</span> TalentHub</a>
        <ul class="nav-links">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="jobs.jsp">Jobs</a></li>
            <li><a href="my-applications.jsp">My Applications</a></li>
            <li><span style="color:#1e3a8a; font-weight:600;">Welcome, <%= currentUser.getFullName() %></span></li>
            <li><a href="logout">Logout</a></li>
        </ul>
    </nav>

    <div class="apply-wrapper">
        <div class="apply-card">
            <h2><%= job.getTitle() %></h2>
            <p class="company-name" style="margin-bottom:12px;">
                <%= job.getCompany() %> • <%= job.getLocation() %> • <%= job.getSalaryRange() != null ? job.getSalaryRange() : "Salary not specified" %>
            </p>
            <div class="tags" style="margin-bottom:14px;">
                <span class="tag"><%= job.getJobType() %></span>
            </div>
            <p style="font-size:14px; color:#334155;"><%= job.getDescription() %></p>

            <h3>Requirements to Apply</h3>
            <ul>
                <li>Updated resume / CV link (Google Drive, LinkedIn, or portfolio URL)</li>
                <li>Relevant skills matching this role (<%= job.getJobType() %>)</li>
                <li>Valid phone number and email address so the recruiter can reach you</li>
                <li>Short note explaining why you are a good fit</li>
            </ul>
        </div>

        <div class="apply-card">
            <h2>Submit Your Application</h2>
            <p style="color:#64748b; font-size:14px; margin-bottom:20px;">
                Applying as <strong><%= currentUser.getFullName() %></strong> (<%= currentUser.getEmail() %>)
            </p>

            <form action="apply" method="post">
                <input type="hidden" name="jobId" value="<%= job.getId() %>">

                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="tel" name="phone" required placeholder="e.g. +91 9876543210">
                </div>

                <div class="form-group">
                    <label>Experience Level</label>
                    <select name="experience" required>
                        <option value="Fresher (0 years)">Fresher (0 years)</option>
                        <option value="0–1 years">0–1 years</option>
                        <option value="1–3 years">1–3 years</option>
                        <option value="3+ years">3+ years</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Resume / Portfolio Link</label>
                    <input type="url" name="resumeUrl" required placeholder="https://drive.google.com/...">
                </div>

                <div class="form-group">
                    <label>Cover Letter / Why should we hire you?</label>
                    <textarea name="coverLetter" rows="4" required placeholder="Briefly describe your skills and experience..."></textarea>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">Submit Application</button>
                    <a href="jobs.jsp" class="btn btn-outline">Cancel</a>
                </div>
            </form>
        </div>
    </div>

</body>
</html>