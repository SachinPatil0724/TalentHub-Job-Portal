package com.jobportal.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.jobportal.dao.UserDAO;
import com.jobportal.model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        String companyName = request.getParameter("companyName");

        if (role == null || role.isEmpty()) {
            role = "JOB_SEEKER";
        }
        if ("JOB_SEEKER".equals(role)) {
            companyName = null;
        }

        User user = new User(fullName, email, password, role, companyName);
        boolean success = userDAO.registerUser(user);

        if (success) {
            response.sendRedirect("login.jsp?msg=registered");
        } else {
            response.sendRedirect("register.jsp?error=failed");
        }
    }
}