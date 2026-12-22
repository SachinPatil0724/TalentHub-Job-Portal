# TalentHub – Online Job Portal

A full-stack Java MVC web application connecting Job Seekers and Recruiters. Built with Java Servlets, JSP, JDBC, and MySQL on Apache Tomcat 10.1.

## Tech Stack
- **Backend:** Java, Servlets, JSP, JDBC
- **Frontend:** HTML5, CSS3
- **Database:** MySQL (`job_portal_db`)
- **Server & Build:** Apache Tomcat 10.1, Maven

## Key Features
- **Authentication & Role-Based Access:** Separate workflows for Job Seekers and Recruiters managed with `HttpSession`.
- **Job Seeker:**
  - Browse and search jobs by keyword, location, and category.
  - Submit applications with resume links and cover letters.
  - Track application status in real time (`APPLIED`, `ACCEPTED`, `REJECTED`).
- **Recruiter:**
  - Post, edit, and delete job listings.
  - Review applicant details on the Recruiter Dashboard (`recruiter-dashboard.jsp`).
  - Accept or reject candidates.

## Project Structure
```text
OnlineJobPortal/
├── database/
│   └── schema.sql            # MySQL table definitions (users, jobs, applications)
├── src/main/
│   ├── java/com/jobportal/
│   │   ├── controller/       # Servlets (Login, Logout, Register, PostJob, EditJob, UpdateStatus, etc.)
│   │   ├── dao/              # Data Access Objects (UserDAO, JobDAO)
│   │   ├── model/            # POJOs (User, Job)
│   │   └── util/             # DBConnection.java
│   └── webapp/               # JSP views & CSS stylesheets
├── .gitignore
└── pom.xml
