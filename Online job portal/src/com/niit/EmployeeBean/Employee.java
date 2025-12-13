package com.niit.EmployeeBean;

import java.io.Serializable;
import java.util.Objects;

/**
 * Employee Bean Class - Represents a job candidate/employee in the Job Portal system
 * 
 * This class encapsulates employee profile information including personal details,
 * authentication credentials, skills, and professional experience.
 * 
 * @author Job Portal Development Team
 * @version 2.0
 * @since 2025-01-01
 */
public class Employee implements Serializable {
    
    /**
     * Serial Version UID for serialization compatibility
     */
    private static final long serialVersionUID = 1L;
    
    // ==================== PRIVATE FIELDS ====================
    
    /**
     * Employee's email address (unique identifier)
     * Format: user@example.com
     */
    private String email;
    
    /**
     * Employee's first name
     */
    private String firstName;
    
    /**
     * Employee's last name
     */
    private String lastName;
    
    /**
     * Employee's username for login (unique)
     */
    private String username;
    
    /**
     * Employee's password (should be hashed in practice)
     * NOTE: Store as hashed value in production
     */
    private String password;
    
    /**
     * Employee's gender
     * Values: Male, Female, Other, Prefer not to say
     */
    private String gender;
    
    /**
     * Years of professional experience
     * Format: "2-5" or "5+" years
     */
    private String experience;
    
    /**
     * Personal Information (contact, address, etc.)
     * Can be extended to separate fields
     */
    private String personalInfo;
    
    /**
     * Comma-separated list of professional skills
     * Example: "Java, Spring Boot, MySQL, REST APIs"
     */
    private String skills;
    
    // ==================== CONSTRUCTORS ====================
    
    /**
     * Default constructor - no-arg constructor
     * Used by frameworks like Hibernate, Jackson for deserialization
     */
    public Employee() {
        super();
    }
    
    /**
     * Constructor with all fields
     * 
     * @param email Employee's email address
     * @param firstName Employee's first name
     * @param lastName Employee's last name
     * @param username Employee's username
     * @param password Employee's password
     * @param gender Employee's gender
     * @param experience Years of professional experience
     * @param personalInfo Employee's personal information
     * @param skills Employee's professional skills
     */
    public Employee(String email, String firstName, String lastName, 
                   String username, String password, String gender, 
                   String experience, String personalInfo, String skills) {
        this.email = email;
        this.firstName = firstName;
        this.lastName = lastName;
        this.username = username;
        this.password = password;
        this.gender = gender;
        this.experience = experience;
        this.personalInfo = personalInfo;
        this.skills = skills;
    }
    
    /**
     * Constructor with essential authentication fields
     * 
     * @param email Employee's email
     * @param username Employee's username
     * @param password Employee's password
     */
    public Employee(String email, String username, String password) {
        this.email = email;
        this.username = username;
        this.password = password;
    }
    
    // ==================== GETTERS AND SETTERS ====================
    
    /**
     * Gets employee's email address
     * 
     * @return email address
     */
    public String getEmail() {
        return email;
    }
    
    /**
     * Sets employee's email address
     * 
     * @param email email address to set
     */
    public void setEmail(String email) {
        this.email = email;
    }
    
    /**
     * Gets employee's first name
     * 
     * @return first name
     */
    public String getFirstName() {
        return firstName;
    }
    
    /**
     * Sets employee's first name
     * 
     * @param firstName first name to set
     */
    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }
    
    /**
     * Gets employee's last name
     * 
     * @return last name
     */
    public String getLastName() {
        return lastName;
    }
    
    /**
     * Sets employee's last name
     * 
     * @param lastName last name to set
     */
    public void setLastName(String lastName) {
        this.lastName = lastName;
    }
    
    /**
     * Gets employee's full name
     * 
     * @return full name (firstName + lastName)
     */
    public String getFullName() {
        return (firstName != null ? firstName : "") + " " + 
               (lastName != null ? lastName : "");
    }
    
    /**
     * Gets employee's username
     * 
     * @return username
     */
    public String getUsername() {
        return username;
    }
    
    /**
     * Sets employee's username
     * 
     * @param username username to set
     */
    public void setUsername(String username) {
        this.username = username;
    }
    
    /**
     * Gets employee's password
     * NOTE: Should not be exposed in production
     * 
     * @return password (hashed in production)
     */
    public String getPassword() {
        return password;
    }
    
    /**
     * Sets employee's password
     * NOTE: Should be hashed before storage
     * 
     * @param password password to set
     */
    public void setPassword(String password) {
        this.password = password;
    }
    
    /**
     * Gets employee's gender
     * 
     * @return gender
     */
    public String getGender() {
        return gender;
    }
    
    /**
     * Sets employee's gender
     * 
     * @param gender gender to set
     */
    public void setGender(String gender) {
        this.gender = gender;
    }
    
    /**
     * Gets employee's years of professional experience
     * 
     * @return experience string (e.g., "2-5 years")
     */
    public String getExperience() {
        return experience;
    }
    
    /**
     * Sets employee's years of professional experience
     * 
     * @param experience experience to set
     */
    public void setExperience(String experience) {
        this.experience = experience;
    }
    
    /**
     * Gets employee's personal information
     * 
     * @return personal information
     */
    public String getPersonalInfo() {
        return personalInfo;
    }
    
    /**
     * Sets employee's personal information
     * 
     * @param personalInfo personal information to set
     */
    public void setPersonalInfo(String personalInfo) {
        this.personalInfo = personalInfo;
    }
    
    /**
     * Gets employee's professional skills
     * 
     * @return comma-separated skills
     */
    public String getSkills() {
        return skills;
    }
    
    /**
     * Sets employee's professional skills
     * 
     * @param skills skills to set (comma-separated)
     */
    public void setSkills(String skills) {
        this.skills = skills;
    }
    
    // ==================== UTILITY METHODS ====================
    
    /**
     * Validates if employee data is complete
     * Checks essential fields like email, username, password
     * 
     * @return true if employee data is valid, false otherwise
     */
    public boolean isValid() {
        return email != null && !email.isEmpty() &&
               username != null && !username.isEmpty() &&
               password != null && !password.isEmpty() &&
               firstName != null && !firstName.isEmpty() &&
               lastName != null && !lastName.isEmpty();
    }
    
    /**
     * Validates email format
     * 
     * @return true if email is valid format, false otherwise
     */
    public boolean isValidEmail() {
        if (email == null || email.isEmpty()) {
            return false;
        }
        return email.matches("^[A-Za-z0-9+_.-]+@(.+)$");
    }
    
    /**
     * Validates password strength
     * Password should be at least 8 characters with mix of cases and numbers
     * 
     * @return true if password is strong, false otherwise
     */
    public boolean isStrongPassword() {
        if (password == null || password.length() < 8) {
            return false;
        }
        boolean hasUpperCase = password.matches(".*[A-Z].*");
        boolean hasLowerCase = password.matches(".*[a-z].*");
        boolean hasNumbers = password.matches(".*[0-9].*");
        return hasUpperCase && hasLowerCase && hasNumbers;
    }
    
    /**
     * Gets skill count
     * 
     * @return number of skills listed
     */
    public int getSkillCount() {
        if (skills == null || skills.isEmpty()) {
            return 0;
        }
        return skills.split(",").length;
    }
    
    /**
     * Gets array of individual skills
     * 
     * @return array of skills
     */
    public String[] getSkillsArray() {
        if (skills == null || skills.isEmpty()) {
            return new String;
        }
        return skills.split(",");
    }
    
    /**
     * Checks if employee has specific skill
     * 
     * @param skill skill to check
     * @return true if employee has the skill
     */
    public boolean hasSkill(String skill) {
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
    
    // ==================== EQUALITY AND HASHING ====================
    
    /**
     * Compares two Employee objects for equality
     * 
     * @param o object to compare with
     * @return true if objects are equal
     */
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Employee employee = (Employee) o;
        return Objects.equals(email, employee.email) &&
               Objects.equals(username, employee.username);
    }
    
    /**
     * Generates hash code for Employee object
     * 
     * @return hash code
     */
    @Override
    public int hashCode() {
        return Objects.hash(email, username);
    }
    
    // ==================== STRING REPRESENTATION ====================
    
    /**
     * Returns string representation of Employee object
     * Safe for logging - does not expose password
     * 
     * @return formatted employee information
     */
    @Override
    public String toString() {
        return "Employee {" +
                "email='" + email + '\'' +
                ", firstName='" + firstName + '\'' +
                ", lastName='" + lastName + '\'' +
                ", username='" + username + '\'' +
                ", gender='" + gender + '\'' +
                ", experience='" + experience + '\'' +
                ", skills='" + skills + '\'' +
                ", personalInfo='" + personalInfo + '\'' +
                '}';
    }
    
    /**
     * Returns detailed string representation for debugging
     * Note: Includes sensitive information, use carefully
     * 
     * @return detailed information including password
     */
    public String toDetailedString() {
        return "Employee {" +
                "email='" + email + '\'' +
                ", firstName='" + firstName + '\'' +
                ", lastName='" + lastName + '\'' +
                ", username='" + username + '\'' +
                ", password='" + password + '\'' +
                ", gender='" + gender + '\'' +
                ", experience='" + experience + '\'' +
                ", skills='" + skills + '\'' +
                ", personalInfo='" + personalInfo + '\'' +
                '}';
    }
}
