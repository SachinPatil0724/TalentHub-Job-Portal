package com.jobportal.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.jobportal.model.User;
import com.jobportal.util.DBConnection;

@WebServlet("/apply")
public class ApplyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int jobId = Integer.parseInt(request.getParameter("jobId"));
        int userId = currentUser.getId();
        String phone = request.getParameter("phone");
        String experience = request.getParameter("experience");
        String resumeUrl = request.getParameter("resumeUrl");
        String coverLetter = request.getParameter("coverLetter");

        try (Connection conn = DBConnection.getConnection()) {
            // Check if already applied
            String checkSql = "SELECT id FROM applications WHERE job_id = ? AND user_id = ?";
            try (PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
                checkPs.setInt(1, jobId);
                checkPs.setInt(2, userId);
                try (ResultSet rs = checkPs.executeQuery()) {
                    if (rs.next()) {
                        response.sendRedirect("jobs.jsp?msg=already");
                        return;
                    }
                }
            }

            // Save application with details
            String insertSql = "INSERT INTO applications (job_id, user_id, phone, experience, resume_url, cover_letter, status) VALUES (?, ?, ?, ?, ?, ?, 'APPLIED')";
            try (PreparedStatement insertPs = conn.prepareStatement(insertSql)) {
                insertPs.setInt(1, jobId);
                insertPs.setInt(2, userId);
                insertPs.setString(3, phone);
                insertPs.setString(4, experience);
                insertPs.setString(5, resumeUrl);
                insertPs.setString(6, coverLetter);
                insertPs.executeUpdate();
            }

            response.sendRedirect("jobs.jsp?msg=applied");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("jobs.jsp?msg=error");
        }
    }
}