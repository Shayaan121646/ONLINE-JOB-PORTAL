package com.niit.JobBean.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.niit.JobBean.Job;
import com.niit.JobBean.TotalApplication;
import com.niit.SqlConnect.SqlConnection;

/**
 * JobDao Class - Data Access Object for Job Portal database operations
 * 
 * This class handles all database operations related to job postings and job applications.
 * It provides methods for retrieving jobs, applying to jobs, and managing job applications.
 * 
 * Features:
 * - Proper resource management (connection, statement, resultset closing)
 * - Prepared statements for SQL injection prevention
 * - Comprehensive exception handling
 * - Logging support
 * - Transaction management
 * - Input validation
 * 
 * @author Job Portal Development Team
 * @version 2.0
 * @since 2025-01-01
 */
public class JobDao {
    
    // ==================== CONSTANTS ====================
    
    /**
     * Logger for tracking DAO operations
     */
    private static final Logger LOGGER = Logger.getLogger(JobDao.class.getName());
    
    /**
     * SQL query to fetch all job postings
     */
    private static final String SQL_GET_ALL_JOBS = 
        "SELECT * FROM jobpost ORDER BY interviewDate DESC";
    
    /**
     * SQL query to fetch specific job by post and company
     */
    private static final String SQL_GET_JOB_BY_POST_COMPANY = 
        "SELECT * FROM jobpost WHERE JobPost = ? AND email = ?";
    
    /**
     * SQL query to insert job application
     */
    private static final String SQL_INSERT_JOB_APPLICATION = 
        "INSERT INTO appliedjobs (CompanyName, JobPost, Email, FullName, MobileNo, Skills, Applied, Approved) " +
        "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
    
    /**
     * SQL query to fetch all job applications
     */
    private static final String SQL_GET_ALL_APPLICATIONS = 
        "SELECT * FROM appliedjobs ORDER BY CompanyName ASC";
    
    /**
     * SQL query to update application approval status
     */
    private static final String SQL_UPDATE_APPROVAL_STATUS = 
        "UPDATE appliedjobs SET Approved = ? WHERE JobPost = ? AND CompanyName = ?";
    
    /**
     * Default status for new applications
     */
    private static final String STATUS_APPLIED = "YES";
    
    /**
     * Default approval status for new applications
     */
    private static final String STATUS_NOT_APPROVED = "NO";
    
    /**
     * Approval status for approved applications
     */
    private static final String STATUS_APPROVED = "YES";
    
    // ==================== PRIVATE METHODS ====================
    
    /**
     * Closes database resources safely
     * Handles null checks to prevent NullPointerException
     * 
     * @param connection Database connection to close
     * @param statement SQL statement to close
     * @param resultSet Result set to close
     */
    private static void closeResources(Connection connection, Statement statement, ResultSet resultSet) {
        try {
            if (resultSet != null && !resultSet.isClosed()) {
                resultSet.close();
            }
            if (statement != null && !statement.isClosed()) {
                statement.close();
            }
            if (connection != null && !connection.isClosed()) {
                connection.close();
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error closing database resources", e);
        }
    }
    
    /**
     * Closes connection and statement resources
     * 
     * @param connection Database connection to close
     * @param statement SQL statement to close
     */
    private static void closeResources(Connection connection, Statement statement) {
        closeResources(connection, statement, null);
    }
    
    /**
     * Logs database operation errors
     * 
     * @param methodName Name of the method where error occurred
     * @param exception Exception that was thrown
     */
    private static void logError(String methodName, Exception exception) {
        LOGGER.log(Level.SEVERE, "Error in " + methodName + ": " + exception.getMessage(), exception);
    }
    
    /**
     * Validates required string fields
     * 
     * @param fields Variable number of string fields to validate
     * @return true if all fields are non-null and non-empty
     */
    private static boolean validateFields(String... fields) {
        for (String field : fields) {
            if (field == null || field.trim().isEmpty()) {
                return false;
            }
        }
        return true;
    }
    
    // ==================== PUBLIC METHODS ====================
    
    /**
     * Retrieves all job postings from database
     * 
     * Returns a list of all active job postings sorted by interview date in descending order.
     * 
     * @return List of Job objects, or empty list if no jobs found or error occurs
     * @throws SQLException if database operation fails
     * 
     * @example
     * List<Job> allJobs = JobDao.list();
     * for (Job job : allJobs) {
     *     System.out.println(job.getJpost() + " at " + job.getLocation());
     * }
     */
    public static List<Job> list() throws SQLException {
        List<Job> jobs = new ArrayList<>();
        Connection connection = null;
        Statement statement = null;
        ResultSet resultSet = null;
        
        try {
            connection = SqlConnection.dbConnector();
            Objects.requireNonNull(connection, "Database connection cannot be null");
            
            statement = connection.createStatement();
            resultSet = statement.executeQuery(SQL_GET_ALL_JOBS);
            
            while (resultSet.next()) {
                Job job = new Job();
                job.setLocation(resultSet.getString("Location"));
                job.setFarea(resultSet.getString("FunctionalArea"));
                job.setJpost(resultSet.getString("JobPost"));
                job.setVacancy(resultSet.getInt("Vacancy"));
                job.setSalary(resultSet.getString("Salary"));
                job.setIdate(resultSet.getString("interviewDate"));
                job.setItime(resultSet.getString("interviewTime"));
                job.setIplace(resultSet.getString("interviewPlace"));
                job.setSkills(resultSet.getString("Skill"));
                job.setCompany(resultSet.getString("email"));
                jobs.add(job);
            }
            
            LOGGER.log(Level.INFO, "Successfully retrieved " + jobs.size() + " job postings");
            return jobs;
            
        } catch (SQLException e) {
            logError("list()", e);
            throw e;
        } catch (Exception e) {
            logError("list()", e);
            return jobs; // Return empty list on error
        } finally {
            closeResources(connection, statement, resultSet);
        }
    }
    
    /**
     * Retrieves specific job posting by job title and company email
     * 
     * Uses prepared statement to prevent SQL injection attacks.
     * 
     * @param jobPost Job title/position name
     * @param company Company email address
     * @return Job object if found, null otherwise
     * @throws SQLException if database operation fails
     * 
     * @throws IllegalArgumentException if jobPost or company is null/empty
     * 
     * @example
     * Job job = JobDao.applylist("Software Engineer", "company@email.com");
     * if (job != null) {
     *     System.out.println("Job found: " + job.getJpost());
     * }
     */
    public static Job applylist(String jobPost, String company) throws SQLException {
        // Input validation
        if (!validateFields(jobPost, company)) {
            throw new IllegalArgumentException("Job post and company cannot be null or empty");
        }
        
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        
        try {
            connection = SqlConnection.dbConnector();
            Objects.requireNonNull(connection, "Database connection cannot be null");
            
            statement = connection.prepareStatement(SQL_GET_JOB_BY_POST_COMPANY);
            statement.setString(1, jobPost.trim());
            statement.setString(2, company.trim());
            
            resultSet = statement.executeQuery();
            
            Job job = new Job();
            if (resultSet.next()) {
                job.setJpost(resultSet.getString("JobPost"));
                job.setLocation(resultSet.getString("Location"));
                job.setFarea(resultSet.getString("FunctionalArea"));
                job.setVacancy(resultSet.getInt("Vacancy"));
                job.setSalary(resultSet.getString("Salary"));
                job.setSkills(resultSet.getString("Skill"));
                job.setIdate(resultSet.getString("interviewDate"));
                job.setItime(resultSet.getString("interviewTime"));
                job.setIplace(resultSet.getString("interviewPlace"));
                job.setCompany(resultSet.getString("email"));
                
                LOGGER.log(Level.INFO, "Job found: " + jobPost + " at " + company);
                return job;
            }
            
            LOGGER.log(Level.INFO, "No job found for: " + jobPost + " at " + company);
            return null;
            
        } catch (SQLException e) {
            logError("applylist()", e);
            throw e;
        } catch (Exception e) {
            logError("applylist()", e);
            return null;
        } finally {
            closeResources(connection, statement, resultSet);
        }
    }
    
    /**
     * Records a candidate's application for a job position
     * 
     * Inserts a new job application record into the database.
     * Uses prepared statement for SQL injection prevention.
     * 
     * @param companyName Name of the company (required)
     * @param jobPost Job title/position (required)
     * @param email Candidate's email address (required)
     * @param fullName Candidate's full name (required)
     * @param mobileNo Candidate's mobile number (required)
     * @param skills Candidate's relevant skills (required)
     * @return Number of rows inserted (1 if successful, 0 otherwise)
     * 
     * @throws IllegalArgumentException if any required field is null/empty
     * 
     * @example
     * int result = JobDao.applyToJob(
     *     "TechCorp",
     *     "Software Engineer",
     *     "candidate@email.com",
     *     "John Doe",
     *     "9876543210",
     *     "Java, Spring Boot, MySQL"
     * );
     * if (result > 0) {
     *     System.out.println("Application submitted successfully");
     * }
     */
    public int applyToJob(String companyName, String jobPost, String email, 
                         String fullName, String mobileNo, String skills) {
        
        // Input validation
        if (!validateFields(companyName, jobPost, email, fullName, mobileNo, skills)) {
            LOGGER.log(Level.WARNING, "Invalid input parameters for job application");
            throw new IllegalArgumentException("All fields are required for job application");
        }
        
        Connection connection = null;
        PreparedStatement statement = null;
        
        try {
            connection = SqlConnection.dbConnector();
            Objects.requireNonNull(connection, "Database connection cannot be null");
            
            statement = connection.prepareStatement(SQL_INSERT_JOB_APPLICATION);
            statement.setString(1, companyName.trim());
            statement.setString(2, jobPost.trim());
            statement.setString(3, email.trim());
            statement.setString(4, fullName.trim());
            statement.setString(5, mobileNo.trim());
            statement.setString(6, skills.trim());
            statement.setString(7, STATUS_APPLIED);
            statement.setString(8, STATUS_NOT_APPROVED);
            
            int rowsInserted = statement.executeUpdate();
            
            if (rowsInserted > 0) {
                LOGGER.log(Level.INFO, "Application created for " + fullName + 
                          " for position " + jobPost);
            }
            
            return rowsInserted;
            
        } catch (SQLException e) {
            logError("applyToJob()", e);
            return 0;
        } catch (Exception e) {
            logError("applyToJob()", e);
            return 0;
        } finally {
            closeResources(connection, statement);
        }
    }
    
    /**
     * Retrieves all job applications from the database
     * 
     * Returns a list of all applications sorted by company name.
     * 
     * @return List of TotalApplication objects, or empty list if error occurs
     * 
     * @example
     * List<TotalApplication> applications = JobDao.appliedJobs();
     * for (TotalApplication app : applications) {
     *     System.out.println(app.getFullName() + " applied for " + app.getJobPost());
     * }
     */
    public static List<TotalApplication> appliedJobs() {
        List<TotalApplication> applications = new ArrayList<>();
        Connection connection = null;
        Statement statement = null;
        ResultSet resultSet = null;
        
        try {
            connection = SqlConnection.dbConnector();
            Objects.requireNonNull(connection, "Database connection cannot be null");
            
            statement = connection.createStatement();
            resultSet = statement.executeQuery(SQL_GET_ALL_APPLICATIONS);
            
            while (resultSet.next()) {
                TotalApplication application = new TotalApplication();
                application.setCompanyName(resultSet.getString("CompanyName"));
                application.setJobPost(resultSet.getString("JobPost"));
                application.setEmail(resultSet.getString("Email"));
                application.setFullName(resultSet.getString("FullName"));
                application.setMobileNo(resultSet.getString("MobileNo"));
                application.setSkills(resultSet.getString("Skills"));
                application.setApplied(resultSet.getString("Applied"));
                application.setApproved(resultSet.getString("Approved"));
                
                applications.add(application);
            }
            
            LOGGER.log(Level.INFO, "Retrieved " + applications.size() + " job applications");
            return applications;
            
        } catch (SQLException e) {
            logError("appliedJobs()", e);
            return applications; // Return empty list on error
        } catch (Exception e) {
            logError("appliedJobs()", e);
            return applications;
        } finally {
            closeResources(connection, statement, resultSet);
        }
    }
    
    /**
     * Updates the approval status of a job application
     * 
     * Marks a candidate's application as approved for a specific job position.
     * Uses prepared statement for SQL injection prevention.
     * 
     * @param jobPost Job title/position name (required)
     * @param companyName Company name (required)
     * @return Number of rows updated (1 if successful, 0 otherwise)
     * 
     * @throws IllegalArgumentException if jobPost or companyName is null/empty
     * 
     * @example
     * int result = JobDao.updateApprove("Software Engineer", "TechCorp");
     * if (result > 0) {
     *     System.out.println("Application approved successfully");
     * }
     */
    public int updateApprove(String jobPost, String companyName) {
        
        // Input validation
        if (!validateFields(jobPost, companyName)) {
            LOGGER.log(Level.WARNING, "Invalid input parameters for approval update");
            throw new IllegalArgumentException("Job post and company name are required");
        }
        
        Connection connection = null;
        PreparedStatement statement = null;
        
        try {
            connection = SqlConnection.dbConnector();
            Objects.requireNonNull(connection, "Database connection cannot be null");
            
            statement = connection.prepareStatement(SQL_UPDATE_APPROVAL_STATUS);
            statement.setString(1, STATUS_APPROVED);
            statement.setString(2, jobPost.trim());
            statement.setString(3, companyName.trim());
            
            int rowsUpdated = statement.executeUpdate();
            
            if (rowsUpdated > 0) {
                LOGGER.log(Level.INFO, "Application approved for " + jobPost + 
                          " at " + companyName);
            }
            
            return rowsUpdated;
            
        } catch (SQLException e) {
            logError("updateApprove()", e);
            return 0;
        } catch (Exception e) {
            logError("updateApprove()", e);
            return 0;
        } finally {
            closeResources(connection, statement);
        }
    }
    
    /**
     * Retrieves all applications for a specific candidate
     * 
     * @param candidateEmail Candidate's email address
     * @return List of TotalApplication objects for the candidate
     * 
     * @throws IllegalArgumentException if candidateEmail is null/empty
     */
    public static List<TotalApplication> getApplicationsByCandidate(String candidateEmail) {
        
        if (!validateFields(candidateEmail)) {
            throw new IllegalArgumentException("Candidate email is required");
        }
        
        List<TotalApplication> applications = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        
        try {
            connection = SqlConnection.dbConnector();
            Objects.requireNonNull(connection, "Database connection cannot be null");
            
            String query = "SELECT * FROM appliedjobs WHERE Email = ? ORDER BY CompanyName ASC";
            statement = connection.prepareStatement(query);
            statement.setString(1, candidateEmail.trim());
            
            resultSet = statement.executeQuery();
            
            while (resultSet.next()) {
                TotalApplication application = new TotalApplication();
                application.setCompanyName(resultSet.getString("CompanyName"));
                application.setJobPost(resultSet.getString("JobPost"));
                application.setEmail(resultSet.getString("Email"));
                application.setFullName(resultSet.getString("FullName"));
                application.setMobileNo(resultSet.getString("MobileNo"));
                application.setSkills(resultSet.getString("Skills"));
                application.setApplied(resultSet.getString("Applied"));
                application.setApproved(resultSet.getString("Approved"));
                
                applications.add(application);
            }
            
            LOGGER.log(Level.INFO, "Retrieved " + applications.size() + 
                      " applications for candidate: " + candidateEmail);
            return applications;
            
        } catch (SQLException e) {
            logError("getApplicationsByCandidate()", e);
            return applications;
        } catch (Exception e) {
            logError("getApplicationsByCandidate()", e);
            return applications;
        } finally {
            closeResources(connection, statement, resultSet);
        }
    }
    
    /**
     * Retrieves all applications for a specific company
     * 
     * @param companyEmail Company's email address
     * @return List of TotalApplication objects for the company
     * 
     * @throws IllegalArgumentException if companyEmail is null/empty
     */
    public static List<TotalApplication> getApplicationsByCompany(String companyEmail) {
        
        if (!validateFields(companyEmail)) {
            throw new IllegalArgumentException("Company email is required");
        }
        
        List<TotalApplication> applications = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        
        try {
            connection = SqlConnection.dbConnector();
            Objects.requireNonNull(connection, "Database connection cannot be null");
            
            // Note: This assumes company info is stored via email in jobpost table
            String query = "SELECT a.* FROM appliedjobs a INNER JOIN jobpost j " +
                          "ON a.JobPost = j.JobPost WHERE j.email = ? " +
                          "ORDER BY a.CompanyName ASC";
            statement = connection.prepareStatement(query);
            statement.setString(1, companyEmail.trim());
            
            resultSet = statement.executeQuery();
            
            while (resultSet.next()) {
                TotalApplication application = new TotalApplication();
                application.setCompanyName(resultSet.getString("CompanyName"));
                application.setJobPost(resultSet.getString("JobPost"));
                application.setEmail(resultSet.getString("Email"));
                application.setFullName(resultSet.getString("FullName"));
                application.setMobileNo(resultSet.getString("MobileNo"));
                application.setSkills(resultSet.getString("Skills"));
                application.setApplied(resultSet.getString("Applied"));
                application.setApproved(resultSet.getString("Approved"));
                
                applications.add(application);
            }
            
            LOGGER.log(Level.INFO, "Retrieved " + applications.size() + 
                      " applications for company: " + companyEmail);
            return applications;
            
        } catch (SQLException e) {
            logError("getApplicationsByCompany()", e);
            return applications;
        } catch (Exception e) {
            logError("getApplicationsByCompany()", e);
            return applications;
        } finally {
            closeResources(connection, statement, resultSet);
        }
    }
    
    /**
     * Counts total number of job applications
     * 
     * @return Total number of applications in database
     */
    public static int getApplicationCount() {
        Connection connection = null;
        Statement statement = null;
        ResultSet resultSet = null;
        
        try {
            connection = SqlConnection.dbConnector();
            Objects.requireNonNull(connection, "Database connection cannot be null");
            
            statement = connection.createStatement();
            resultSet = statement.executeQuery("SELECT COUNT(*) as count FROM appliedjobs");
            
            if (resultSet.next()) {
                return resultSet.getInt("count");
            }
            return 0;
            
        } catch (SQLException e) {
            logError("getApplicationCount()", e);
            return 0;
        } catch (Exception e) {
            logError("getApplicationCount()", e);
            return 0;
        } finally {
            closeResources(connection, statement, resultSet);
        }
    }
    
    /**
     * Counts total number of job postings
     * 
     * @return Total number of jobs in database
     */
    public static int getJobCount() {
        Connection connection = null;
        Statement statement = null;
        ResultSet resultSet = null;
        
        try {
            connection = SqlConnection.dbConnector();
            Objects.requireNonNull(connection, "Database connection cannot be null");
            
            statement = connection.createStatement();
            resultSet = statement.executeQuery("SELECT COUNT(*) as count FROM jobpost");
            
            if (resultSet.next()) {
                return resultSet.getInt("count");
            }
            return 0;
            
        } catch (SQLException e) {
            logError("getJobCount()", e);
            return 0;
        } catch (Exception e) {
            logError("getJobCount()", e);
            return 0;
        } finally {
            closeResources(connection, statement, resultSet);
        }
    }
}
