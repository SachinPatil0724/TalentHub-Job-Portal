package com.jobportal.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL = "jdbc:mysql://localhost:3306/job_portal_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = ""; // Leave empty for default XAMPP MySQL

    public static Connection getConnection() throws SQLException {
        try {
            // Load the MySQL JDBC driver (provided by mysql-connector-j-9.2.0.jar)
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found. Check your Maven dependencies.", e);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    // Quick test method to verify the database connection
    public static void main(String[] args) {
        try (Connection conn = getConnection()) {
            if (conn != null && !conn.isClosed()) {
                System.out.println("SUCCESS: Connected to job_portal_db successfully!");
            }
        } catch (SQLException e) {
            System.out.println("FAILED: Could not connect to the database.");
            e.printStackTrace();
        }
    }
}