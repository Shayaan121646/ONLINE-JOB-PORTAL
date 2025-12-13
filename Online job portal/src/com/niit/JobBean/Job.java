package com.niit.JobBean;

import java.io.Serializable;
import java.util.Objects;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;

/**
 * Job Bean Class - Represents a job posting in the Job Portal system
 * 
 * This class encapsulates job posting information including position details,
 * location, interview schedule, required skills, and company information.
 * 
 * Features:
 * - Comprehensive field validation
 * - Serializable for session storage
 * - Professional documentation
 * - Utility methods for common operations
 * - Date/Time handling
 * 
 * @author Job Portal Development Team
 * @version 2.0
 * @since 2025-01-01
 */
public class Job implements Serializable {
    
    /**
     * Serial Version UID for serialization compatibility
     */
    private static final long serialVersionUID = 1L;
    
    // ==================== CONSTANTS ====================
    
    /**
     * Date format for interview dates
     */
    private static final String DATE_FORMAT = "yyyy-MM-dd";
    
    /**
     * Time format for interview times
     */
    private static final String TIME_FORMAT = "HH:mm";
    
    /**
     * Minimum vacancy count
     */
    private static final int MIN_VACANCY = 1;
    
    /**
     * Maximum vacancy count
     */
    private static final int MAX_VACANCY = 999;
    
    // ==================== PRIVATE FIELDS ====================
    
    /**
     * Job location (city/region)
     * Example: "Delhi", "Bangalore", "Mumbai"
     */
    private String location;
    
    /**
     * Functional area/industry
     * Example: "Software", "Banking", "IT"
     */
    private String functionalArea;
    
    /**
     * Job title/position name
     * Example: "Software Engineer", "Manager", "Developer"
     */
    private String jobPost;
    
    /**
     * Number of vacancies available
     * Range: 1 - 999
     */
    private int vacancy;
    
    /**
     * Salary range
     * Example: "5,00,000 - 10,00,000 per annum"
     */
    private String salary;
    
    /**
     * Interview date
     * Format: yyyy-MM-dd
     */
    private String interviewDate;
    
    /**
     * Interview time
     * Format: HH:mm (24-hour format)
     */
    private String interviewTime;
    
    /**
     * Interview location/address
     */
    private String interviewPlace;
    
    /**
     * Comma-separated list of required skills
     * Example: "Java, Spring Boot, MySQL, REST APIs"
     */
    private String skills;
    
    /**
     * Company email (unique identifier for company)
     */
    private String company;
    
    // ==================== CONSTRUCTORS ====================
    
    /**
     * Default constructor - no-arg constructor
     * Used by frameworks like Hibernate, Jackson for deserialization
     */
    public Job() {
        super();
    }
    
    /**
     * Constructor with all fields
     * 
     * @param location Job location
     * @param functionalArea Functional area/industry
     * @param jobPost Job title/position
     * @param vacancy Number of vacancies
     * @param salary Salary range
     * @param interviewDate Interview date (yyyy-MM-dd)
     * @param interviewTime Interview time (HH:mm)
     * @param interviewPlace Interview location
     * @param skills Required skills (comma-separated)
     * @param company Company email
     */
    public Job(String location, String functionalArea, String jobPost, int vacancy,
               String salary, String interviewDate, String interviewTime,
               String interviewPlace, String skills, String company) {
        this.location = location;
        this.functionalArea = functionalArea;
        this.jobPost = jobPost;
        this.vacancy = vacancy;
        this.salary = salary;
        this.interviewDate = interviewDate;
        this.interviewTime = interviewTime;
        this.interviewPlace = interviewPlace;
        this.skills = skills;
        this.company = company;
    }
    
    /**
     * Constructor with essential job information
     * 
     * @param jobPost Job title/position
     * @param location Job location
     * @param functionalArea Functional area
     * @param company Company email
     */
    public Job(String jobPost, String location, String functionalArea, String company) {
        this.jobPost = jobPost;
        this.location = location;
        this.functionalArea = functionalArea;
        this.company = company;
    }
    
    // ==================== GETTERS AND SETTERS ====================
    
    /**
     * Gets job location
     * 
     * @return location
     */
    public String getLocation() {
        return location;
    }
    
    /**
     * Sets job location
     * 
     * @param location location to set
     */
    public void setLocation(String location) {
        this.location = location;
    }
    
    /**
     * Gets functional area/industry
     * 
     * @return functional area
     */
    public String getFunctionalArea() {
        return functionalArea;
    }
    
    /**
     * Sets functional area/industry
     * 
     * @param functionalArea functional area to set
     */
    public void setFunctionalArea(String functionalArea) {
        this.functionalArea = functionalArea;
    }
    
    /**
     * Gets job title/position name
     * 
     * @return job post/title
     */
    public String getJobPost() {
        return jobPost;
    }
    
    /**
     * Sets job title/position name
     * 
     * @param jobPost job post to set
     */
    public void setJobPost(String jobPost) {
        this.jobPost = jobPost;
    }
    
    /**
     * Gets number of vacancies
     * 
     * @return vacancy count
     */
    public int getVacancy() {
        return vacancy;
    }
    
    /**
     * Sets number of vacancies
     * 
     * @param vacancy vacancy count to set
     * @throws IllegalArgumentException if vacancy is not in valid range
     */
    public void setVacancy(int vacancy) {
        if (vacancy < MIN_VACANCY || vacancy > MAX_VACANCY) {
            throw new IllegalArgumentException(
                "Vacancy must be between " + MIN_VACANCY + " and " + MAX_VACANCY);
        }
        this.vacancy = vacancy;
    }
    
    /**
     * Gets salary range
     * 
     * @return salary information
     */
    public String getSalary() {
        return salary;
    }
    
    /**
     * Sets salary range
     * 
     * @param salary salary to set
     */
    public void setSalary(String salary) {
        this.salary = salary;
    }
    
    /**
     * Gets interview date
     * 
     * @return interview date (yyyy-MM-dd)
     */
    public String getInterviewDate() {
        return interviewDate;
    }
    
    /**
     * Sets interview date
     * 
     * @param interviewDate interview date to set (yyyy-MM-dd format)
     * @throws IllegalArgumentException if date format is invalid
     */
    public void setInterviewDate(String interviewDate) {
        if (interviewDate != null && !interviewDate.isEmpty()) {
            validateDateFormat(interviewDate);
        }
        this.interviewDate = interviewDate;
    }
    
    /**
     * Gets interview time
     * 
     * @return interview time (HH:mm)
     */
    public String getInterviewTime() {
        return interviewTime;
    }
    
    /**
     * Sets interview time
     * 
     * @param interviewTime interview time to set (HH:mm format)
     * @throws IllegalArgumentException if time format is invalid
     */
    public void setInterviewTime(String interviewTime) {
        if (interviewTime != null && !interviewTime.isEmpty()) {
            validateTimeFormat(interviewTime);
        }
        this.interviewTime = interviewTime;
    }
    
    /**
     * Gets interview location
     * 
     * @return interview place/address
     */
    public String getInterviewPlace() {
        return interviewPlace;
    }
    
    /**
     * Sets interview location
     * 
     * @param interviewPlace interview place to set
     */
    public void setInterviewPlace(String interviewPlace) {
        this.interviewPlace = interviewPlace;
    }
    
    /**
     * Gets required skills
     * 
     * @return comma-separated skills
     */
    public String getSkills() {
        return skills;
    }
    
    /**
     * Sets required skills
     * 
     * @param skills skills to set (comma-separated)
     */
    public void setSkills(String skills) {
        this.skills = skills;
    }
    
    /**
     * Gets company email
     * 
     * @return company identifier
     */
    public String getCompany() {
        return company;
    }
    
    /**
     * Sets company email
     * 
     * @param company company email to set
     */
    public void setCompany(String company) {
        this.company = company;
    }
    
    // ==================== DEPRECATED METHODS (for backward compatibility) ====================
    
    /**
     * Gets functional area (alternative name)
     * 
     * @return functional area
     * @deprecated Use getFunctionalArea() instead
     */
    @Deprecated
    public String getFarea() {
        return getFunctionalArea();
    }
    
    /**
     * Sets functional area (alternative name)
     * 
     * @param farea functional area to set
     * @deprecated Use setFunctionalArea() instead
     */
    @Deprecated
    public void setFarea(String farea) {
        setFunctionalArea(farea);
    }
    
    /**
     * Gets interview date (alternative name)
     * 
     * @return interview date
     * @deprecated Use getInterviewDate() instead
     */
    @Deprecated
    public String getIdate() {
        return getInterviewDate();
    }
    
    /**
     * Sets interview date (alternative name)
     * 
     * @param idate interview date to set
     * @deprecated Use setInterviewDate() instead
     */
    @Deprecated
    public void setIdate(String idate) {
        setInterviewDate(idate);
    }
    
    /**
     * Gets interview time (alternative name)
     * 
     * @return interview time
     * @deprecated Use getInterviewTime() instead
     */
    @Deprecated
    public String getItime() {
        return getInterviewTime();
    }
    
    /**
     * Sets interview time (alternative name)
     * 
     * @param itime interview time to set
     * @deprecated Use setInterviewTime() instead
     */
    @Deprecated
    public void setItime(String itime) {
        setInterviewTime(itime);
    }
    
    /**
     * Gets interview place (alternative name)
     * 
     * @return interview place
     * @deprecated Use getInterviewPlace() instead
     */
    @Deprecated
    public String getIplace() {
        return getInterviewPlace();
    }
    
    /**
     * Sets interview place (alternative name)
     * 
     * @param iplace interview place to set
     * @deprecated Use setInterviewPlace() instead
     */
    @Deprecated
    public void setIplace(String iplace) {
        setInterviewPlace(iplace);
    }
    
    // ==================== VALIDATION METHODS ====================
    
    /**
     * Validates if job posting data is complete
     * Checks all essential fields
     * 
     * @return true if job data is valid, false otherwise
     */
    public boolean isValid() {
        return location != null && !location.isEmpty() &&
               functionalArea != null && !functionalArea.isEmpty() &&
               jobPost != null && !jobPost.isEmpty() &&
               vacancy > 0 && vacancy <= MAX_VACANCY &&
               salary != null && !salary.isEmpty() &&
               interviewDate != null && !interviewDate.isEmpty() &&
               interviewTime != null && !interviewTime.isEmpty() &&
               interviewPlace != null && !interviewPlace.isEmpty() &&
               skills != null && !skills.isEmpty() &&
               company != null && !company.isEmpty();
    }
    
    /**
     * Validates date format (yyyy-MM-dd)
     * 
     * @param date date string to validate
     * @throws IllegalArgumentException if date format is invalid
     */
    private void validateDateFormat(String date) {
        try {
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern(DATE_FORMAT);
            LocalDate.parse(date, formatter);
        } catch (Exception e) {
            throw new IllegalArgumentException(
                "Invalid date format. Expected: " + DATE_FORMAT + ", Got: " + date);
        }
    }
    
    /**
     * Validates time format (HH:mm)
     * 
     * @param time time string to validate
     * @throws IllegalArgumentException if time format is invalid
     */
    private void validateTimeFormat(String time) {
        try {
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern(TIME_FORMAT);
            LocalTime.parse(time, formatter);
        } catch (Exception e) {
            throw new IllegalArgumentException(
                "Invalid time format. Expected: " + TIME_FORMAT + ", Got: " + time);
        }
    }
    
    /**
     * Validates vacancy count
     * 
     * @return true if vacancy is in valid range
     */
    public boolean isValidVacancy() {
        return vacancy >= MIN_VACANCY && vacancy <= MAX_VACANCY;
    }
    
    // ==================== UTILITY METHODS ====================
    
    /**
     * Gets array of individual skills
     * 
     * @return array of skills parsed from comma-separated string
     */
    public String[] getSkillsArray() {
        if (skills == null || skills.isEmpty()) {
            return new String;
        }
        return skills.split(",");
    }
    
    /**
     * Gets skill count
     * 
     * @return number of skills required for this job
     */
    public int getSkillCount() {
        if (skills == null || skills.isEmpty()) {
            return 0;
        }
        return getSkillsArray().length;
    }
    
    /**
     * Checks if job requires specific skill
     * 
     * @param skill skill to check
     * @return true if job requires the skill
     */
    public boolean requiresSkill(String skill) {
        if (skills == null || skill == null) {
            return false;
        }
        String[] skillsArray = getSkillsArray();
        for (String s : skillsArray) {
            if (s.trim().equalsIgnoreCase(skill.trim())) {
                return true;
            }
        }
        return false;
    }
    
    /**
     * Gets job summary for display
     * 
     * @return formatted job summary
     */
    public String getJobSummary() {
        return jobPost + " at " + location + 
               " (" + vacancy + " vacancies)";
    }
    
    /**
     * Gets full job description
     * 
     * @return complete job information
     */
    public String getFullDescription() {
        return "Position: " + jobPost +
               "\nLocation: " + location +
               "\nFunctional Area: " + functionalArea +
               "\nVacancies: " + vacancy +
               "\nSalary: " + salary +
               "\nSkills Required: " + skills +
               "\nInterview Date: " + interviewDate +
               "\nInterview Time: " + interviewTime +
               "\nInterview Location: " + interviewPlace +
               "\nCompany: " + company;
    }
    
    // ==================== EQUALITY AND HASHING ====================
    
    /**
     * Compares two Job objects for equality
     * 
     * @param o object to compare with
     * @return true if objects are equal
     */
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Job job = (Job) o;
        return Objects.equals(jobPost, job.jobPost) &&
               Objects.equals(company, job.company) &&
               Objects.equals(interviewDate, job.interviewDate);
    }
    
    /**
     * Generates hash code for Job object
     * 
     * @return hash code
     */
    @Override
    public int hashCode() {
        return Objects.hash(jobPost, company, interviewDate);
    }
    
    // ==================== STRING REPRESENTATION ====================
    
    /**
     * Returns string representation of Job object
     * 
     * @return formatted job information
     */
    @Override
    public String toString() {
        return "Job {" +
                "jobPost='" + jobPost + '\'' +
                ", location='" + location + '\'' +
                ", functionalArea='" + functionalArea + '\'' +
                ", vacancy=" + vacancy +
                ", salary='" + salary + '\'' +
                ", skills='" + skills + '\'' +
                ", interviewDate='" + interviewDate + '\'' +
                ", interviewTime='" + interviewTime + '\'' +
                ", company='" + company + '\'' +
                '}';
    }
}
