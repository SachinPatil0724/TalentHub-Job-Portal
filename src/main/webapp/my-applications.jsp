<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, com.jobportal.model.User, com.jobportal.util.DBConnection" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Applications - TalentHub</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .page-wrapper {
            max-width: 960px;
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
        }
        .apps-table th {
            background: #f8fafc;
            color: #334155;
            font-weight: 600;
        }
        .status-badge {
            background: #dcfce7;
            color: #15803d;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
        }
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

    <div class="page-wrapper">
        <h2 style="margin-bottom: 20px; color: #0f172a;">My Applications</h2>

        <table class="apps-table">
            <thead>
                <tr>
                    <th>Job Title</th>
                    <th>Company</th>
                    <th>Location</th>
                    <th>Experience</th>
                    <th>Resume</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                    boolean hasRows = false;
                    String sql = "SELECT j.title, j.company, j.location, a.experience, a.resume_url, a.status " +
                                 "FROM applications a JOIN jobs j ON a.job_id = j.id " +
                                 "WHERE a.user_id = ? ORDER BY a.applied_at DESC";
                    try (Connection conn = DBConnection.getConnection();
                         PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setInt(1, currentUser.getId());
                        try (ResultSet rs = ps.executeQuery()) {
                            while (rs.next()) {
                                hasRows = true;
                %>
                <tr>
                    <td><strong><%= rs.getString("title") %></strong></td>
                    <td><%= rs.getString("company") %></td>
                    <td><%= rs.getString("location") %></td>
                    <td><%= rs.getString("experience") != null ? rs.getString("experience") : "-" %></td>
                    <td>
                        <% if (rs.getString("resume_url") != null && !rs.getString("resume_url").isEmpty()) { %>
                            <a href="<%= rs.getString("resume_url") %>" target="_blank" style="color:#1e3a8a; font-weight:600;">View</a>
                        <% } else { %>
                            -
                        <% } %>
                    </td>
                    <td><span class="status-badge"><%= rs.getString("status") %></span></td>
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
                    <td colspan="6" style="text-align:center; color:#64748b; padding:24px;">
                        You haven't applied to any jobs yet. <a href="jobs.jsp" style="color:#1e3a8a; font-weight:600;">Browse Jobs</a>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>

</body>
</html>