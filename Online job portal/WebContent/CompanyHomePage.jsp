<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Company Dashboard - Job Portal</title>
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
        
        .navbar-inverse .navbar-nav > li.active > a:hover {
            background-color: rgba(255, 255, 255, 0.2);
        }
        
        .navbar-inverse .navbar-nav.navbar-right > li > a {
            padding: 15px 20px;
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
        
        .sidebar h3 {
            color: #667eea;
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 20px;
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
        
        .btn-danger-custom {
            display: inline-block;
            padding: 12px 28px;
            background-color: #e74c3c;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            font-size: 14px;
        }
        
        .btn-danger-custom:hover {
            background-color: #c0392b;
            color: white;
            text-decoration: none;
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
        
        /* ==================== ALERTS ==================== */
        .alert-box {
            padding: 15px 20px;
            border-radius: 6px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 12px;
            animation: slideDown 0.3s ease-out;
        }
        
        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .alert-info {
            background-color: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }
        
        .alert-success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .alert-warning {
            background-color: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }
        
        .alert-danger {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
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
            .btn-secondary-custom,
            .btn-danger-custom {
                width: 100%;
                text-align: center;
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
        String companyName = (String) session.getAttribute("companyName");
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
                <a class="navbar-brand" href="CompanyDashboard.jsp">📋 JobPortal</a>
            </div>
            <div class="collapse navbar-collapse" id="myNavbar">
                <ul class="nav navbar-nav">
                    <li class="active"><a href="CompanyDashboard.jsp">Dashboard</a></li>
                    <li><a href="#about">About</a></li>
                    <li><a href="ViewJobs.jsp">Jobs</a></li>
                    <li><a href="#contact">Contact</a></li>
                </ul>
                <ul class="nav navbar-nav navbar-right">
                    <li><a href="#"><span class="glyphicon glyphicon-user"></span> <%= companyName != null ? companyName : username %></a></li>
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
                <h3>Menu</h3>
                <ul class="sidebar-menu">
                    <li><a href="AddJobs.jsp" class="active"><span class="menu-icon">➕</span> Add Job</a></li>
                    <li><a href="ViewJobs.jsp"><span class="menu-icon">👁️</span> View Jobs</a></li>
                    <li><a href="ManageJobs.jsp"><span class="menu-icon">⚙️</span> Manage Jobs</a></li>
                    <li><a href="JobApplications.jsp"><span class="menu-icon">📄</span> Job Applications</a></li>
                    <li><a href="CandidateProfiles.jsp"><span class="menu-icon">👥</span> Candidates</a></li>
                    <li><a href="CompanyProfile.jsp"><span class="menu-icon">📝</span> Company Profile</a></li>
                </ul>
            </div>

            <!-- Main Content Area -->
            <div class="col-sm-9 col-md-10 main-content">
                <!-- Welcome Section -->
                <div class="page-header">
                    <h1>Welcome, <%= companyName != null ? companyName : username %>! 👋</h1>
                    <p>Manage your jobs and applications from your company dashboard</p>
                </div>

                <!-- Statistics Section -->
                <div class="stats-container">
                    <div class="stat-card">
                        <div class="stat-icon">📊</div>
                        <div class="stat-value" id="activeJobs">0</div>
                        <div class="stat-label">Active Jobs</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon">📋</div>
                        <div class="stat-value" id="totalApplications">0</div>
                        <div class="stat-label">Applications</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon">⭐</div>
                        <div class="stat-value" id="totalCandidates">0</div>
                        <div class="stat-label">Candidates</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon">📅</div>
                        <div class="stat-value" id="thisMonth">0</div>
                        <div class="stat-label">This Month</div>
                    </div>
                </div>

                <!-- Quick Actions Section -->
                <div class="card-section">
                    <h2 class="section-title">Quick Actions</h2>
                    <div class="dashboard-card">
                        <h3>Post a New Job</h3>
                        <p>Create and publish a new job listing to attract qualified candidates for your company.</p>
                        <a href="AddJobs.jsp" class="btn-primary-custom">Create Job Listing</a>
                    </div>
                </div>

                <!-- Recent Activity Section -->
                <div class="card-section">
                    <h2 class="section-title">Recent Activity</h2>
                    <div class="dashboard-card">
                        <h3>📈 Your Job Portal Stats</h3>
                        <p>You have active job listings and are receiving applications from candidates. Check the dashboard regularly for new applications and manage your postings efficiently.</p>
                        <div style="margin-top: 15px;">
                            <a href="ViewJobs.jsp" class="btn-secondary-custom">View All Jobs</a>
                            <a href="JobApplications.jsp" class="btn-primary-custom" style="margin-left: 10px;">View Applications</a>
                        </div>
                    </div>
                </div>

                <!-- Help Section -->
                <div class="card-section">
                    <h2 class="section-title">Need Help?</h2>
                    <div class="dashboard-card">
                        <h3>📞 Support & Resources</h3>
                        <p><strong>Quick Tips:</strong></p>
                        <ul style="margin-left: 20px; line-height: 1.8;">
                            <li>Provide detailed job descriptions to attract better candidates</li>
                            <li>Review applications regularly to find the best matches</li>
                            <li>Update your company profile with latest information</li>
                            <li>Use filters to find candidates with specific skills</li>
                            <li>Schedule interviews directly from your dashboard</li>
                        </ul>
                        <p style="margin-top: 15px;">
                            <strong>Contact Support:</strong> <a href="mailto:support@jobportal.com">support@jobportal.com</a> | Phone: +1 (555) 123-4567
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 JobPortal. All rights reserved. | <a href="#">Privacy Policy</a> | <a href="#">Terms of Service</a> | <a href="#">Contact Us</a></p>
    </footer>

    <!-- Scripts -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
    <script>
        // Initialize dashboard statistics (placeholder - update with real data from backend)
        document.addEventListener('DOMContentLoaded', function() {
            // Simulate fetching stats from backend
            document.getElementById('activeJobs').textContent = '12';
            document.getElementById('totalApplications').textContent = '48';
            document.getElementById('totalCandidates').textContent = '35';
            document.getElementById('thisMonth').textContent = '8';
        });
        
        // Active menu item highlighting
        document.querySelectorAll('.sidebar-menu a').forEach(link => {
            if (link.href === window.location.href) {
                link.classList.add('active');
            }
        });
        
        // Smooth scrolling for navigation links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function(e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({ behavior: 'smooth' });
                }
            });
        });
    </script>
</body>
</html>
