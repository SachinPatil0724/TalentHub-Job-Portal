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

@WebServlet("/edit-job")
public class EditJobServlet extends HttpServlet {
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

        int jobId = Integer.parseInt(request.getParameter("jobId"));
        String title = request.getParameter("title");
        String company = request.getParameter("company");
        String location = request.getParameter("location");
        String jobType = request.getParameter("jobType");
        String salaryRange = request.getParameter("salaryRange");
        String description = request.getParameter("description");

        String sql = "UPDATE jobs SET title=?, company=?, location=?, job_type=?, salary_range=?, description=? " +
                     "WHERE id=? AND recruiter_id=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, title);
            ps.setString(2, company);
            ps.setString(3, location);
            ps.setString(4, jobType);
            ps.setString(5, salaryRange);
            ps.setString(6, description);
            ps.setInt(7, jobId);
            ps.setInt(8, currentUser.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        response.sendRedirect("recruiter-dashboard.jsp");
    }
}