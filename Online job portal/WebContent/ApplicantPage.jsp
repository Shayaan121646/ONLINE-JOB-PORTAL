<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Candidate Dashboard - Job Portal</title>
    <link rel="shortcut icon" href="https://cdn-icons-png.flaticon.com/512/747/747376.png">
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
        
        /* ==================== NAVBAR ==================== */
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 0;
            margin: 0;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            border-radius: 0;
        }
        
        .navbar-inverse .navbar-brand {
            color: white;
            font-size: 24px;
            font-weight: 700;
            padding: 15px 20px;
            transition: all 0.3s ease;
        }
        
        .navbar-inverse .navbar-brand:hover {
            color: #f0f0f0;
            transform: scale(1.05);
        }
        
        .navbar-inverse .navbar-nav > li > a {
            color: rgba(255, 255, 255, 0.9);
            font-weight: 500;
            padding: 15px 20px;
            transition: all 0.3s ease;
            border-bottom: 3px solid transparent;
        }
        
        .navbar-inverse .navbar-nav > li > a:hover {
            color: white;
            background-color: rgba(255, 255, 255, 0.1);
            border-bottom-color: #ffc107;
        }
        
        .navbar-inverse .navbar-nav > li.active > a {
            background-color: rgba(255, 255, 255, 0.15);
            color: white;
            border-bottom-color: #ffc107;
        }
        
        .navbar-toggle {
            border-color: rgba(255, 255, 255, 0.3);
            margin-top: 12px;
            margin-bottom: 12px;
        }
        
        .navbar-toggle .icon-bar {
            background-color: white;
        }
        
        /* ==================== MAIN CONTAINER ==================== */
        .container-fluid {
            padding: 0;
        }
        
        .content-wrapper {
            background: white;
            min-height: calc(100vh - 100px);
            display: flex;
            flex-direction: column;
        }
        
        /* ==================== SIDEBAR ==================== */
        .sidebar {
            background: linear-gradient(180deg, #f8f9fa 0%, #f1f3f5 100%);
            padding: 30px 20px;
            border-right: 1px solid #e0e0e0;
            min-height: 100%;
            box-shadow: 2px 0 8px rgba(0, 0, 0, 0.05);
        }
        
        .profile-section {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #e0e0e0;
        }
        
        .profile-avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            margin: 0 auto 15px;
            border: 4px solid #667eea;
            object-fit: cover;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .profile-avatar:hover {
            transform: scale(1.05);
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
        }
        
        .profile-name {
            color: #333;
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 5px;
        }
        
        .profile-title {
            color: #667eea;
            font-size: 14px;
            font-weight: 600;
        }
        
        .sidebar h3 {
            color: #667eea;
            font-size: 16px;
            font-weight: 700;
            margin-bottom: 15px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 2px solid #667eea;
            padding-bottom: 10px;
        }
        
        .sidebar-menu {
            list-style: none;
            margin: 0;
            padding: 0;
        }
        
        .sidebar-menu li {
            margin-bottom: 12px;
        }
        
        .sidebar-menu a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            color: #333;
            text-decoration: none;
            border-radius: 6px;
            transition: all 0.3s ease;
            font-weight: 500;
            border-left: 4px solid transparent;
        }
        
        .sidebar-menu a:hover {
            background-color: #e8eaf6;
            color: #667eea;
            border-left-color: #667eea;
            transform: translateX(5px);
        }
        
        .sidebar-menu a.active {
            background-color: #e8eaf6;
            color: #667eea;
            border-left-color: #667eea;
        }
        
        .menu-icon {
            font-size: 18px;
            width: 20px;
            text-align: center;
        }
        
        /* ==================== MAIN CONTENT ==================== */
        .main-content {
            flex: 1;
            padding: 40px;
            overflow-y: auto;
        }
        
        .page-header {
            margin-bottom: 40px;
        }
        
        .page-header h1 {
            font-size: 36px;
            color: #333;
            margin-bottom: 10px;
            font-weight: 700;
        }
        
        .page-header p {
            color: #666;
            font-size: 16px;
            margin: 0;
        }
        
        /* ==================== STATS ==================== */
        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }
        
        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
            text-align: center;
            transition: all 0.3s ease;
            border-top: 4px solid #667eea;
        }
        
        .stat-card:hover {
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
            transform: translateY(-5px);
        }
        
        .stat-icon {
            font-size: 36px;
            color: #667eea;
            margin-bottom: 15px;
        }
        
        .stat-value {
            font-size: 28px;
            color: #333;
            font-weight: 700;
            margin-bottom: 5px;
        }
        
        .stat-label {
            color: #666;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        /* ==================== CARDS ==================== */
        .card-section {
            margin-bottom: 40px;
        }
        
        .section-title {
            font-size: 22px;
            color: #333;
            font-weight: 700;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #e0e0e0;
        }
        
        .dashboard-card {
            background: white;
            border-radius: 10px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
            transition: all 0.3s ease;
            border-left: 4px solid #667eea;
        }
        
        .dashboard-card:hover {
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
            transform: translateY(-5px);
        }
        
        .dashboard-card h3 {
            color: #333;
            font-size: 20px;
            margin-bottom: 15px;
            font-weight: 700;
        }
        
        .dashboard-card p {
            color: #666;
            line-height: 1.6;
            margin-bottom: 10px;
        }
        
        .dashboard-card ol {
            margin-left: 20px;
            line-height: 1.8;
            color: #666;
        }
        
        .dashboard-card li {
            margin-bottom: 8px;
        }
        
        /* ==================== BUTTONS ==================== */
        .btn-primary-custom {
            display: inline-block;
            padding: 12px 28px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .btn-primary-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
            color: white;
            text-decoration: none;
        }
        
        .btn-secondary-custom {
            display: inline-block;
            padding: 12px 28px;
            background-color: #f0f0f0;
            color: #333;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: 1px solid #e0e0e0;
            cursor: pointer;
            font-size: 14px;
        }
        
        .btn-secondary-custom:hover {
            background-color: #e0e0e0;
            color: #333;
            text-decoration: none;
        }
        
        /* ==================== IMAGE MODAL ==================== */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            padding-top: 50px;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0, 0, 0, 0.9);
            animation: fadeIn 0.3s ease;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        .modal-content {
            margin: auto;
            display: block;
            width: 80%;
            max-width: 700px;
            animation: zoomIn 0.3s ease;
        }
        
        @keyframes zoomIn {
            from { transform: scale(0.8); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }
        
        .modal-caption {
            margin: auto;
            display: block;
            width: 80%;
            max-width: 700px;
            text-align: center;
            color: #ccc;
            padding: 20px 0;
            height: auto;
        }
        
        .close-modal {
            position: absolute;
            top: 20px;
            right: 35px;
            color: #f1f1f1;
            font-size: 40px;
            font-weight: bold;
            transition: 0.3s;
            cursor: pointer;
        }
        
        .close-modal:hover {
            color: #bbb;
        }
        
        /* ==================== FOOTER ==================== */
        footer {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 25px;
            text-align: center;
            margin-top: auto;
            box-shadow: 0 -4px 15px rgba(0, 0, 0, 0.1);
        }
        
        footer p {
            margin: 0;
            font-size: 14px;
        }
        
        footer a {
            color: #ffc107;
            text-decoration: none;
            font-weight: 600;
        }
        
        footer a:hover {
            text-decoration: underline;
        }
        
        /* ==================== RESPONSIVE ==================== */
        @media (max-width: 768px) {
            .main-content {
                padding: 20px;
            }
            
            .page-header h1 {
                font-size: 28px;
            }
            
            .sidebar {
                padding: 20px 15px;
            }
            
            .sidebar-menu a {
                padding: 10px 12px;
                font-size: 14px;
            }
            
            .stats-container {
                grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
                gap: 15px;
            }
            
            .stat-card {
                padding: 15px;
            }
            
            .stat-value {
                font-size: 24px;
            }
            
            .stat-icon {
                font-size: 28px;
            }
            
            .dashboard-card {
                padding: 15px;
            }
            
            .profile-avatar {
                width: 100px;
                height: 100px;
            }
        }
        
        @media (max-width: 480px) {
            .main-content {
                padding: 15px;
            }
            
            .page-header h1 {
                font-size: 24px;
            }
            
            .section-title {
                font-size: 18px;
            }
            
            .stats-container {
                grid-template-columns: 1fr;
            }
            
            .btn-primary-custom,
            .btn-secondary-custom {
                width: 100%;
                text-align: center;
                margin-bottom: 10px;
            }
            
            .profile-avatar {
                width: 80px;
                height: 80px;
            }
        }
    </style>
</head>
<body>
    <!-- Session Check (must be first) -->
    <%
        response.setHeader("Cache-Control", "no-cache,no-store,must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setHeader("Expires", "0");
        
        if (session.getAttribute("username") == null) {
            response.sendRedirect("HomePage.html");
            return;
        }
        
        String username = (String) session.getAttribute("username");
        String candidateName = (String) session.getAttribute("candidateName");
    %>

    <!-- Navigation Bar -->
    <nav class="navbar navbar-inverse">
        <div class="container-fluid">
            <div class="navbar-header">
                <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#myNavbar">
                    <span class="icon-bar"></span>
                    <span class="icon-bar"></span>
                    <span class="icon-bar"></span>
                </button>
                <a class="navbar-brand" href="CandidateDashboard.jsp">🎯 JobPortal</a>
            </div>
            <div class="collapse navbar-collapse" id="myNavbar">
                <ul class="nav navbar-nav">
                    <li class="active"><a href="CandidateDashboard.jsp">Dashboard</a></li>
                    <li><a href="JobSearch.jsp">Job Search</a></li>
                    <li><a href="MyApplications.jsp">My Applications</a></li>
                    <li><a href="Help.jsp">Help</a></li>
                </ul>
                <ul class="nav navbar-nav navbar-right">
                    <li><a href="#"><span class="glyphicon glyphicon-user"></span> <%= candidateName != null ? candidateName : username %></a></li>
                    <li><a href="LogOut"><span class="glyphicon glyphicon-log-out"></span> Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container-fluid content-wrapper">
        <div class="row" style="margin: 0; height: 100%;">
            <!-- Sidebar -->
            <div class="col-sm-3 col-md-2 sidebar">
                <!-- Profile Section -->
                <div class="profile-section">
                    <img src="data:image/png;base64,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" alt="Profile Avatar" class="profile-avatar" id="profileImg">
                    <div class="profile-name"><%= candidateName != null ? candidateName : username %></div>
                    <div class="profile-title">Job Candidate</div>
                </div>

                <!-- Menu -->
                <h3>Menu</h3>
                <ul class="sidebar-menu">
                    <li><a href="UpdateProfile.jsp"><span class="menu-icon">✏️</span> Update Profile</a></li>
                    <li><a href="JobSearch.jsp"><span class="menu-icon">🔍</span> Job Search</a></li>
                    <li><a href="UploadResume.jsp"><span class="menu-icon">📄</span> Upload Resume</a></li>
                    <li><a href="MyApplications.jsp"><span class="menu-icon">📋</span> My Applications</a></li>
                    <li><a href="SavedJobs.jsp"><span class="menu-icon">⭐</span> Saved Jobs</a></li>
                </ul>
            </div>

            <!-- Main Content Area -->
            <div class="col-sm-9 col-md-10 main-content">
                <!-- Welcome Section -->
                <div class="page-header">
                    <h1>Welcome, <%= candidateName != null ? candidateName : username %>! 👋</h1>
                    <p>Manage your job applications and career opportunities</p>
                </div>

                <!-- Statistics Section -->
                <div class="stats-container">
                    <div class="stat-card">
                        <div class="stat-icon">📋</div>
                        <div class="stat-value" id="applications">0</div>
                        <div class="stat-label">Applications</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon">⭐</div>
                        <div class="stat-value" id="savedJobs">0</div>
                        <div class="stat-label">Saved Jobs</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon">📑</div>
                        <div class="stat-value" id="resume">Resume</div>
                        <div class="stat-label">Status</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon">✅</div>
                        <div class="stat-value" id="profileComplete">75%</div>
                        <div class="stat-label">Profile Complete</div>
                    </div>
                </div>

                <!-- Quick Actions Section -->
                <div class="card-section">
                    <h2 class="section-title">Quick Actions</h2>
                    <div class="dashboard-card">
                        <h3>🔍 Find Jobs</h3>
                        <p>Browse through hundreds of job opportunities and apply to positions that match your skills and interests.</p>
                        <div style="margin-top: 15px;">
                            <a href="JobSearch.jsp" class="btn-primary-custom">Search Jobs</a>
                        </div>
                    </div>
                    <div class="dashboard-card">
                        <h3>📄 Upload Resume</h3>
                        <p>Upload or update your resume to make sure employers have your latest information and qualifications.</p>
                        <div style="margin-top: 15px;">
                            <a href="UploadResume.jsp" class="btn-secondary-custom">Upload Now</a>
                        </div>
                    </div>
                </div>

                <!-- Career Trends Section -->
                <div class="card-section">
                    <h2 class="section-title">Top Technology Trends 2024</h2>
                    <div class="dashboard-card">
                        <h3>📈 Career Opportunities in Tech</h3>
                        <p>Stay ahead of the curve by learning about the hottest technology trends that are creating job opportunities:</p>
                        <ol>
                            <li><strong>Artificial Intelligence (AI)</strong> - Rapid growth in AI roles and applications</li>
                            <li><strong>Machine Learning</strong> - High demand for ML engineers and data scientists</li>
                            <li><strong>Cloud Computing</strong> - AWS, Azure, and GCP skills are in high demand</li>
                            <li><strong>Cybersecurity</strong> - Growing need for security professionals</li>
                            <li><strong>Data Science</strong> - Data analytics and business intelligence roles</li>
                            <li><strong>DevOps & Automation</strong> - Infrastructure and CI/CD specialists needed</li>
                            <li><strong>Blockchain</strong> - Emerging opportunities in distributed systems</li>
                            <li><strong>IoT (Internet of Things)</strong> - Connected devices and smart systems</li>
                        </ol>
                    </div>
                </div>

                <!-- Resume Tips Section -->
                <div class="card-section">
                    <h2 class="section-title">Resume Best Practices</h2>
                    <div class="dashboard-card">
                        <h3>✅ Do's and Don'ts of an Impactful Resume</h3>
                        <p>Make your resume stand out to employers with these professional tips:</p>
                        <img src="https://www.simplilearn.com/ice9/free_resources_article_thumb/the-dos-and-donts-of-an-impactful-resume.jpg" 
                             alt="Resume Tips" 
                             id="resumeTipsImg"
                             style="width: 100%; max-width: 400px; margin: 20px 0; border-radius: 8px; cursor: pointer; transition: all 0.3s ease;">
                        <p style="font-size: 13px; color: #999; margin-top: 10px;">Click image to enlarge</p>
                        <p style="margin-top: 15px;"><strong>Key Tips:</strong></p>
                        <ul style="margin-left: 20px; line-height: 1.8;">
                            <li>Keep your resume to 1-2 pages</li>
                            <li>Use clear, professional formatting</li>
                            <li>Highlight relevant skills and achievements</li>
                            <li>Include quantifiable accomplishments</li>
                            <li>Tailor your resume for each job application</li>
                            <li>Proofread thoroughly for errors</li>
                            <li>Use action verbs to describe accomplishments</li>
                            <li>Include relevant keywords for ATS systems</li>
                        </ul>
                    </div>
                </div>

                <!-- Application Tips Section -->
                <div class="card-section">
                    <h2 class="section-title">Application Tips</h2>
                    <div class="dashboard-card">
                        <h3>💡 Maximize Your Success</h3>
                        <ul style="margin-left: 20px; line-height: 1.8;">
                            <li>Apply early - positions fill up quickly</li>
                            <li>Customize cover letters for each application</li>
                            <li>Follow all application instructions carefully</li>
                            <li>Keep track of submitted applications</li>
                            <li>Prepare for interviews with company research</li>
                            <li>Follow up appropriately after applying</li>
                            <li>Network with professionals in your field</li>
                            <li>Continuously update your skills and knowledge</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Image Modal -->
    <div id="imageModal" class="modal">
        <span class="close-modal">&times;</span>
        <img class="modal-content" id="modalImage">
        <div class="modal-caption" id="modalCaption"></div>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 JobPortal. All rights reserved. | <a href="#">Privacy Policy</a> | <a href="#">Terms of Service</a> | <a href="#">Contact Us</a></p>
    </footer>

    <!-- Scripts -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
    <script>
        // Initialize dashboard statistics
        document.addEventListener('DOMContentLoaded', function() {
            document.getElementById('applications').textContent = '5';
            document.getElementById('savedJobs').textContent = '12';
            document.getElementById('resume').textContent = 'Updated';
            document.getElementById('profileComplete').textContent = '85%';
        });
        
        // Image Modal Functionality
        const modal = document.getElementById('imageModal');
        const profileImg = document.getElementById('profileImg');
        const resumeTipsImg = document.getElementById('resumeTipsImg');
        const modalImage = document.getElementById('modalImage');
        const modalCaption = document.getElementById('modalCaption');
        const closeBtn = document.querySelector('.close-modal');
        
        // Open modal for profile image
        profileImg.addEventListener('click', function() {
            modal.style.display = 'block';
            modalImage.src = this.src;
            modalCaption.textContent = 'Your Profile Picture';
        });
        
        // Open modal for resume tips image
        resumeTipsImg.addEventListener('click', function() {
            modal.style.display = 'block';
            modalImage.src = this.src;
            modalCaption.textContent = 'Resume Best Practices Guide';
        });
        
        // Close modal
        closeBtn.addEventListener('click', function() {
            modal.style.display = 'none';
        });
        
        // Close modal when clicking outside
        window.addEventListener('click', function(event) {
            if (event.target === modal) {
                modal.style.display = 'none';
            }
        });
        
        // Active menu highlighting
        document.querySelectorAll('.sidebar-menu a').forEach(link => {
            if (link.href === window.location.href) {
                link.classList.add('active');
            }
        });
    </script>
</body>
</html>
