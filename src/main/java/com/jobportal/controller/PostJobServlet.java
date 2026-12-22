package com.jobportal.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.jobportal.model.User;
import com.jobportal.util.DBConnection;

@WebServlet("/post-job")
public class PostJobServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (currentUser == null || !"RECRUITER".equals(currentUser.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String title = request.getParameter("title");
        String company = request.getParameter("company");
        String location = request.getParameter("location");
        String jobType = request.getParameter("jobType");
        String salaryRange = request.getParameter("salaryRange");
        String description = request.getParameter("description");

        String sql = "INSERT INTO jobs (recruiter_id, title, company, location, job_type, salary_range, description) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, currentUser.getId());
            ps.setString(2, title);
            ps.setString(3, company);
            ps.setString(4, location);
            ps.setString(5, jobType);
            ps.setString(6, salaryRange);
            ps.setString(7, description);
            ps.executeUpdate();

            response.sendRedirect("jobs.jsp");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("post-job.jsp?error=failed");
        }
    }
}