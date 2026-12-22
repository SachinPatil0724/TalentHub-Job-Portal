package com.jobportal.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import com.jobportal.model.Job;
import com.jobportal.util.DBConnection;

public class JobDAO {

    public List<Job> searchJobs(String keyword, String location, String category) {
        List<Job> jobs = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM jobs WHERE 1=1");

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (title LIKE ? OR company LIKE ? OR description LIKE ?)");
        }
        if (location != null && !location.trim().isEmpty()) {
            sql.append(" AND location LIKE ?");
        }
        if (category != null && !category.trim().isEmpty()) {
            sql.append(" AND job_type = ?");
        }
        sql.append(" ORDER BY posted_at DESC");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int index = 1;
            if (keyword != null && !keyword.trim().isEmpty()) {
                String kw = "%" + keyword.trim() + "%";
                ps.setString(index++, kw);
                ps.setString(index++, kw);
                ps.setString(index++, kw);
            }
            if (location != null && !location.trim().isEmpty()) {
                ps.setString(index++, "%" + location.trim() + "%");
            }
            if (category != null && !category.trim().isEmpty()) {
                ps.setString(index++, category.trim());
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Job job = new Job();
                    job.setId(rs.getInt("id"));
                    job.setRecruiterId(rs.getInt("recruiter_id"));
                    job.setTitle(rs.getString("title"));
                    job.setCompany(rs.getString("company"));
                    job.setLocation(rs.getString("location"));
                    job.setJobType(rs.getString("job_type"));
                    job.setSalaryRange(rs.getString("salary_range"));
                    job.setDescription(rs.getString("description"));
                    jobs.add(job);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return jobs;
    }

    public Job getJobById(int jobId) {
        String sql = "SELECT * FROM jobs WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, jobId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Job job = new Job();
                    job.setId(rs.getInt("id"));
                    job.setRecruiterId(rs.getInt("recruiter_id"));
                    job.setTitle(rs.getString("title"));
                    job.setCompany(rs.getString("company"));
                    job.setLocation(rs.getString("location"));
                    job.setJobType(rs.getString("job_type"));
                    job.setSalaryRange(rs.getString("salary_range"));
                    job.setDescription(rs.getString("description"));
                    return job;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}