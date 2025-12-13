<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="java.util.List"%>
<%@ page import="com.niit.JobBean.Job"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Job Opportunities - Job Portal</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f7fa;
            color: #333;
        }
        
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .header h1 {
            font-size: 32px;
            margin-bottom: 10px;
        }
        
        .header p {
            font-size: 16px;
            opacity: 0.9;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 30px 20px;
        }
        
        .filters {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 30px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }
        
        .filters h3 {
            margin-bottom: 15px;
            color: #333;
        }
        
        .filter-group {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 15px;
        }
        
        .filter-group input, .filter-group select {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }
        
        .filter-group button {
            padding: 10px 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 600;
        }
        
        .filter-group button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .job-list {
            display: grid;
            gap: 20px;
        }
        
        .job-card {
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            border-left: 4px solid #667eea;
        }
        
        .job-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.15);
        }
        
        .job-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }
        
        .job-title {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }
        
        .company-name {
            font-size: 16px;
            color: #667eea;
            font-weight: 500;
        }
        
        .salary-badge {
            background-color: #d4f1d4;
            color: #2d5016;
            padding: 8px 16px;
            border-radius: 4px;
            font-weight: 600;
        }
        
        .job-meta {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin: 15px 0;
            padding: 15px 0;
            border-top: 1px solid #eee;
            border-bottom: 1px solid #eee;
        }
        
        .meta-item {
            display: flex;
            flex-direction: column;
        }
        
        .meta-label {
            font-weight: 600;
            color: #666;
            font-size: 12px;
            text-transform: uppercase;
            margin-bottom: 4px;
        }
        
        .meta-value {
            color: #333;
            font-size: 14px;
        }
        
        .skills-section {
            margin: 15px 0;
        }
        
        .skills-title {
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
        }
        
        .skill-tag {
            display: inline-block;
            background-color: #e8edf7;
            color: #667eea;
            padding: 4px 12px;
            border-radius: 20px;
            margin-right: 8px;
            margin-bottom: 8px;
            font-size: 12px;
            font-weight: 500;
        }
        
        .job-actions {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }
        
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            flex: 1;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .btn-secondary {
            background-color: #f0f0f0;
            color: #333;
        }
        
        .btn-secondary:hover {
            background-color: #e0e0e0;
        }
        
        .no-jobs {
            text-align: center;
            padding: 50px;
            color: #999;
        }
        
        @media (max-width: 768px) {
            .filter-group {
                grid-template-columns: 1fr;
            }
            
            .job-header {
                flex-direction: column;
            }
            
            .salary-badge {
                margin-top: 10px;
            }
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Available Opportunities</h1>
        <p>Find and apply for the best jobs that match your skills</p>
    </div>
    
    <div class="container">
        <!-- Filter Section -->
        <div class="filters">
            <h3>Filter Jobs</h3>
            <form id="filterForm" method="GET" action="${pageContext.request.contextPath}/jobApply">
                <div class="filter-group">
                    <input type="text" name="searchLocation" placeholder="Location (e.g., Mumbai, Delhi)"
                        value="${param.searchLocation}">
                    
                    <input type="text" name="searchPosition" placeholder="Job Position"
                        value="${param.searchPosition}">
                    
                    <select name="salaryRange">
                        <option value="">All Salary Ranges</option>
                        <option value="0-5">0-5 LPA</option>
                        <option value="5-10">5-10 LPA</option>
                        <option value="10-15">10-15 LPA</option>
                        <option value="15-25">15-25 LPA</option>
                        <option value="25+">25+ LPA</option>
                    </select>
                    
                    <button type="submit">Search</button>
                    <a href="${pageContext.request.contextPath}/jobApply" class="btn btn-secondary">Clear</a>
                </div>
            </form>
        </div>
        
        <!-- Jobs List -->
        <div class="job-list">
            <c:choose>
                <c:when test="${empty jobList}">
                    <div class="no-jobs">
                        <h3>No jobs found</h3>
                        <p>Try adjusting your search filters to find more opportunities</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach items="${jobList}" var="job">
                        <div class="job-card">
                            <div class="job-header">
                                <div>
                                    <div class="job-title">${fn:escapeXml(job.getJpost())}</div>
                                    <div class="company-name">${fn:escapeXml(job.getCompany())}</div>
                                </div>
                                <div class="salary-badge">
                                    ₹<fmt:formatNumber value="${job.getSalary()}" type="number" maxFractionDigits="0" />
                                </div>
                            </div>
                            
                            <div class="job-meta">
                                <div class="meta-item">
                                    <span class="meta-label">Location</span>
                                    <span class="meta-value">${fn:escapeXml(job.getLocation())}</span>
                                </div>
                                <div class="meta-item">
                                    <span class="meta-label">Department</span>
                                    <span class="meta-value">${fn:escapeXml(job.getFarea())}</span>
                                </div>
                                <div class="meta-item">
                                    <span class="meta-label">Interview Date</span>
                                    <span class="meta-value"><fmt:formatDate value="${job.getIdate()}" pattern="dd-MMM-yyyy" /></span>
                                </div>
                                <div class="meta-item">
                                    <span class="meta-label">Time</span>
                                    <span class="meta-value">${fn:escapeXml(job.getItime())}</span>
                                </div>
                                <div class="meta-item">
                                    <span class="meta-label">Venue</span>
                                    <span class="meta-value">${fn:escapeXml(job.getIplace())}</span>
                                </div>
                                <div class="meta-item">
                                    <span class="meta-label">Contact</span>
                                    <span class="meta-value">${fn:escapeXml(job.getCompanyMail())}</span>
                                </div>
                            </div>
                            
                            <div class="skills-section">
                                <div class="skills-title">Required Skills:</div>
                                <c:forTokens items="${job.getSkills()}" delims="," var="skill">
                                    <span class="skill-tag">${fn:trim(fn:escapeXml(skill))}</span>
                                </c:forTokens>
                            </div>
                            
                            <div class="job-actions">
                                <form method="POST" action="${pageContext.request.contextPath}/applyJob" style="flex: 1;">
                                    <input type="hidden" name="jobId" value="${job.getId()}">
                                    <button type="submit" class="btn btn-primary">Apply Now</button>
                                </form>
                                <button class="btn btn-secondary" onclick="shareJob(${job.getId()})">Share</button>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    
    <script>
        function shareJob(jobId) {
            const jobUrl = window.location.href + '?jobId=' + jobId;
            if (navigator.share) {
                navigator.share({
                    title: 'Check out this job!',
                    url: jobUrl
                }).catch(err => console.log('Share failed:', err));
            } else {
                alert('Job URL: ' + jobUrl);
            }
        }
    </script>
</body>
</html>
