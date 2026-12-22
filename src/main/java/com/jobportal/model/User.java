package com.jobportal.model;

public class User {
    private int id;
    private String fullName;
    private String email;
    private String password;
    private String role; // "JOB_SEEKER" or "RECRUITER"
    private String companyName;

    public User() {}

    public User(String fullName, String email, String password, String role, String companyName) {
        this.fullName = fullName;
        this.email = email;
        this.password = password;
        this.role = role;
        this.companyName = companyName;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public String getCompanyName() { return companyName; }
    public void setCompanyName(String companyName) { this.companyName = companyName; }
}