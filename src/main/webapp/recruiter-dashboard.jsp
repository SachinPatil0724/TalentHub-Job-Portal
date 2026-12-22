<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, com.jobportal.model.User, com.jobportal.util.DBConnection" %>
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
    <title>Recruiter Dashboard - TalentHub</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .page-wrapper {
            max-width: 1150px;
            margin: 40px auto;
            padding: 0 20px;
        }
        .apps-table {
            width: 100%;
            border-collapse: collapse;
            background: #ffffff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(15, 23, 42, 0.06);
            border: 1px solid #e2e8f0;
        }
        .apps-table th, .apps-table td {
            padding: 14px 16px;
            text-align: left;
            border-bottom: 1px solid #f1f5f9;
            font-size: 14px;
            vertical-align: top;
        }
        .apps-table th {
            background: #f8fafc;
            color: #334155;
            font-weight: 600;
        }
        .status-badge {
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
        }
        .status-APPLIED { background: #e0f2fe; color: #0369a1; }
        .status-ACCEPTED { background: #dcfce7; color: #15803d; }
        .status-REJECTED { background: #fee2e2; color: #dc2626; }
        .action-btn {
            border: none;
            padding: 6px 10px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            margin-right: 4px;
        }
        .btn-accept { background: #16a34a; color: #ffffff; }
        .btn-reject { background: #dc2626; color: #ffffff; }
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
        <div class="nav-actions">
            <a href="post-job.jsp" class="btn btn-primary">Post a Job</a>
        </div>
    </nav>

    <div class="page-wrapper">
        <h2 style="margin-bottom: 8px; color: #0f172a;">Recruiter Dashboard</h2>
        <p style="color: #64748b; margin-bottom: 24px;">View and manage candidates who have applied to your posted jobs.</p>

        <table class="apps-table">
            <thead>
                <tr>
                    <th>Job Title</th>
                    <th>Applicant</th>
                    <th>Email / Phone</th>
                    <th>Experience</th>
                    <th>Cover Letter</th>
                    <th>Resume</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    boolean hasRows = false;
                    String sql = "SELECT a.id AS app_id, j.title, u.full_name, u.email, a.phone, a.experience, a.resume_url, a.cover_letter, a.status " +
                                 "FROM applications a " +
                                 "JOIN jobs j ON a.job_id = j.id " +
                                 "JOIN users u ON a.user_id = u.id " +
                                 "WHERE j.recruiter_id = ? " +
                                 "ORDER BY a.applied_at DESC";
                    try (Connection conn = DBConnection.getConnection();
                         PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setInt(1, currentUser.getId());
                        try (ResultSet rs = ps.executeQuery()) {
                            while (rs.next()) {
                                hasRows = true;
                                int appId = rs.getInt("app_id");
                                String status = rs.getString("status");
                %>
                <tr>
                    <td><strong><%= rs.getString("title") %></strong></td>
                    <td><%= rs.getString("full_name") %></td>
                    <td>
                        <%= rs.getString("email") %><br>
                        <span style="color:#64748b; font-size:13px;"><%= rs.getString("phone") != null ? rs.getString("phone") : "-" %></span>
                    </td>
                    <td><%= rs.getString("experience") != null ? rs.getString("experience") : "-" %></td>
                    <td style="max-width:200px; color:#475569;"><%= rs.getString("cover_letter") != null ? rs.getString("cover_letter") : "-" %></td>
                    <td>
                        <% if (rs.getString("resume_url") != null && !rs.getString("resume_url").isEmpty()) { %>
                            <a href="<%= rs.getString("resume_url") %>" target="_blank" style="color:#1e3a8a; font-weight:600;">View</a>
                        <% } else { %>
                            -
                        <% } %>
                    </td>
                    <td><span class="status-badge status-<%= status %>"><%= status %></span></td>
                    <td style="white-space:nowrap;">
                        <form action="update-status" method="post" style="display:inline;">
                            <input type="hidden" name="appId" value="<%= appId %>">
                            <input type="hidden" name="status" value="ACCEPTED">
                            <button type="submit" class="action-btn btn-accept">Accept</button>
                        </form>
                        <form action="update-status" method="post" style="display:inline;">
                            <input type="hidden" name="appId" value="<%= appId %>">
                            <input type="hidden" name="status" value="REJECTED">
                            <button type="submit" class="action-btn btn-reject">Reject</button>
                        </form>
                    </td>
                </tr>
                <%
                            }
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                    if (!hasRows) {
                %>
                <tr>
                    <td colspan="8" style="text-align:center; color:#64748b; padding:24px;">
                        No applications received yet. <a href="post-job.jsp" style="color:#1e3a8a; font-weight:600;">Post a Job</a> to attract candidates.
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>

        <h2 style="margin: 40px 0 8px; color: #0f172a;">My Posted Jobs</h2>
        <p style="color: #64748b; margin-bottom: 20px;">Manage or remove your active job listings.</p>

        <table class="apps-table">
            <thead>
                <tr>
                    <th>Job Title</th>
                    <th>Company</th>
                    <th>Location</th>
                    <th>Type</th>
                    <th>Salary</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    boolean hasJobs = false;
                    String jobsSql = "SELECT id, title, company, location, job_type, salary_range " +
                                     "FROM jobs WHERE recruiter_id = ? ORDER BY posted_at DESC";
                    try (Connection conn = DBConnection.getConnection();
                         PreparedStatement ps = conn.prepareStatement(jobsSql)) {
                        ps.setInt(1, currentUser.getId());
                        try (ResultSet rs = ps.executeQuery()) {
                            while (rs.next()) {
                                hasJobs = true;
                                int jobId = rs.getInt("id");
                %>
                <tr>
                    <td><strong><%= rs.getString("title") %></strong></td>
                    <td><%= rs.getString("company") %></td>
                    <td><%= rs.getString("location") %></td>
                    <td><%= rs.getString("job_type") %></td>
                    <td><%= rs.getString("salary_range") != null ? rs.getString("salary_range") : "-" %></td>
                    <td style="white-space:nowrap;">
                        <a href="edit-job.jsp?jobId=<%= jobId %>" class="action-btn" style="background:#2563eb; color:#ffffff; text-decoration:none; display:inline-block;">Edit</a>
                        <form action="delete-job" method="post" onsubmit="return confirm('Delete this job posting?');" style="display:inline;">
                            <input type="hidden" name="jobId" value="<%= jobId %>">
                            <button type="submit" class="action-btn btn-reject">Delete</button>
                        </form>
                    </td>
                </tr>
                <%
                            }
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                    if (!hasJobs) {
                %>
                <tr>
                    <td colspan="6" style="text-align:center; color:#64748b; padding:24px;">
                        You haven't posted any jobs yet. <a href="post-job.jsp" style="color:#1e3a8a; font-weight:600;">Post a Job</a>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>

</body>
</html>