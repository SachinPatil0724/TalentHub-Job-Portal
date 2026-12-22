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

@WebServlet("/update-status")
public class UpdateStatusServlet extends HttpServlet {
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

        int appId = Integer.parseInt(request.getParameter("appId"));
        String status = request.getParameter("status");

        if (!"ACCEPTED".equals(status) && !"REJECTED".equals(status)) {
            response.sendRedirect("recruiter-dashboard.jsp");
            return;
        }

        // Only update applications belonging to jobs posted by this recruiter
        String sql = "UPDATE applications a " +
                     "JOIN jobs j ON a.job_id = j.id " +
                     "SET a.status = ? " +
                     "WHERE a.id = ? AND j.recruiter_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, appId);
            ps.setInt(3, currentUser.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        response.sendRedirect("recruiter-dashboard.jsp");
    }
}