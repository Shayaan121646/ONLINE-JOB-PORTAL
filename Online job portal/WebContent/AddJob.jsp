<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Job - Job Portal</title>
    <link rel="shortcut icon" href="https://cdn-icons-png.flaticon.com/512/747/747376.png">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
            color: #333;
        }
        
        /* ==================== HEADER ==================== */
        .page-header {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 30px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }
        
        .header-content h1 {
            font-size: 32px;
            color: #333;
            margin-bottom: 5px;
            font-weight: 700;
        }
        
        .header-content p {
            color: #666;
            font-size: 14px;
            margin: 0;
        }
        
        .user-info {
            background: #f0f0f0;
            padding: 12px 20px;
            border-radius: 6px;
            font-weight: 600;
            color: #333;
        }
        
        .user-info span {
            color: #667eea;
        }
        
        /* ==================== CONTAINER ==================== */
        .container {
            max-width: 900px;
            margin: 0 auto;
        }
        
        .form-wrapper {
            background: white;
            border-radius: 12px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            padding: 50px;
            animation: slideUp 0.5s ease-out;
        }
        
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        /* ==================== FORM TITLE ==================== */
        .form-title {
            text-align: center;
            margin-bottom: 40px;
            border-bottom: 2px solid #e0e0e0;
            padding-bottom: 20px;
        }
        
        .form-title h2 {
            font-size: 28px;
            color: #333;
            margin-bottom: 10px;
            font-weight: 700;
        }
        
        .form-title p {
            color: #666;
            font-size: 15px;
        }
        
        /* ==================== FORM LAYOUT ==================== */
        form {
            width: 100%;
        }
        
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            margin-bottom: 24px;
        }
        
        .form-row.full {
            grid-template-columns: 1fr;
        }
        
        /* ==================== FORM GROUP ==================== */
        .form-group {
            display: flex;
            flex-direction: column;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 600;
            font-size: 14px;
        }
        
        .required {
            color: #e74c3c;
            margin-left: 3px;
        }
        
        input[type="text"],
        input[type="email"],
        input[type="date"],
        input[type="time"],
        input[type="number"],
        select,
        textarea {
            padding: 14px 16px;
            border: 2px solid #e0e0e0;
            border-radius: 6px;
            font-size: 15px;
            font-family: 'Segoe UI', sans-serif;
            transition: all 0.3s ease;
            background-color: #f9f9f9;
            color: #333;
        }
        
        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="date"]:focus,
        input[type="time"]:focus,
        input[type="number"]:focus,
        select:focus,
        textarea:focus {
            outline: none;
            border-color: #667eea;
            background-color: white;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }
        
        input[type="text"].error,
        select.error,
        textarea.error {
            border-color: #e74c3c;
            background-color: #fadbd8;
        }
        
        input[type="text"].error:focus,
        select.error:focus,
        textarea.error:focus {
            box-shadow: 0 0 0 4px rgba(231, 76, 60, 0.1);
        }
        
        input[type="text"].success,
        select.success {
            border-color: #27ae60;
            background-color: #d5f4e6;
        }
        
        input::placeholder {
            color: #aaa;
        }
        
        select {
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%23333' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 12px center;
            background-size: 16px;
            padding-right: 40px;
        }
        
        textarea {
            resize: vertical;
            min-height: 100px;
            font-family: 'Segoe UI', sans-serif;
        }
        
        /* ==================== ERROR & SUCCESS MESSAGES ==================== */
        .error-message {
            color: #e74c3c;
            font-size: 12px;
            margin-top: 6px;
            display: none;
            animation: slideDown 0.3s ease-out;
        }
        
        .error-message.show {
            display: flex;
            align-items: center;
            gap: 6px;
        }
        
        .success-message {
            color: #27ae60;
            font-size: 12px;
            margin-top: 6px;
            display: none;
        }
        
        .success-message.show {
            display: flex;
            align-items: center;
            gap: 6px;
        }
        
        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-5px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        /* ==================== ALERT BOXES ==================== */
        .alert-box {
            padding: 15px 20px;
            border-radius: 6px;
            margin-bottom: 20px;
            display: none;
            animation: slideDown 0.3s ease-out;
        }
        
        .alert-box.show {
            display: block;
        }
        
        .alert-success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .alert-error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .alert-info {
            background-color: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }
        
        /* ==================== BUTTON GROUP ==================== */
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 40px;
            padding-top: 30px;
            border-top: 1px solid #e0e0e0;
        }
        
        button[type="submit"],
        button[type="reset"] {
            flex: 1;
            padding: 14px 28px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        button[type="submit"] {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        button[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }
        
        button[type="submit"]:active {
            transform: translateY(0);
        }
        
        button[type="submit"]:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }
        
        button[type="reset"] {
            background-color: #f0f0f0;
            color: #333;
            border: 1px solid #e0e0e0;
        }
        
        button[type="reset"]:hover {
            background-color: #e0e0e0;
        }
        
        /* ==================== FORM SECTIONS ==================== */
        .section-header {
            font-size: 18px;
            color: #333;
            font-weight: 700;
            margin: 30px 0 20px 0;
            padding-bottom: 10px;
            border-bottom: 2px solid #e8eaf6;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .section-header:first-child {
            margin-top: 0;
        }
        
        /* ==================== HELPFUL HINTS ==================== */
        .form-hint {
            background-color: #f5f7fa;
            padding: 12px;
            border-left: 4px solid #667eea;
            border-radius: 4px;
            margin-top: 8px;
            font-size: 13px;
            color: #666;
            line-height: 1.5;
        }
        
        /* ==================== RESPONSIVE ==================== */
        @media (max-width: 768px) {
            .form-wrapper {
                padding: 30px;
            }
            
            .form-row {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            
            .form-title h2 {
                font-size: 24px;
            }
            
            .page-header {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .form-actions {
                flex-direction: column;
            }
            
            button[type="submit"],
            button[type="reset"] {
                width: 100%;
            }
        }
        
        @media (max-width: 480px) {
            .form-wrapper {
                padding: 20px;
            }
            
            .form-title h2 {
                font-size: 22px;
            }
            
            input[type="text"],
            input[type="email"],
            input[type="date"],
            input[type="time"],
            input[type="number"],
            select,
            textarea {
                font-size: 16px;
            }
            
            .page-header {
                padding: 15px;
            }
        }
    </style>
</head>
<body>
    <!-- Session Check -->
    <%
        response.setHeader("Cache-Control", "no-cache,no-store,must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setHeader("Expires", "0");
        
        if (session.getAttribute("username") == null) {
            response.sendRedirect("HomePage.html");
            return;
        }
        
        String username = (String) session.getAttribute("username");
        String email = (String) session.getAttribute("email");
        String companyName = (String) session.getAttribute("companyName");
    %>

    <!-- Header -->
    <div class="page-header">
        <div class="header-content">
            <h1>📝 Add New Job Posting</h1>
            <p>Create and publish a new job listing to attract qualified candidates</p>
        </div>
        <div class="user-info">
            Welcome, <span><%= companyName != null ? companyName : username %></span>
        </div>
    </div>

    <!-- Main Container -->
    <div class="container">
        <div class="form-wrapper">
            <!-- Form Title -->
            <div class="form-title">
                <h2>Job Details</h2>
                <p>Fill in the job information below. All fields marked with <span class="required">*</span> are required.</p>
            </div>

            <!-- Alert Messages -->
            <div class="alert-box alert-success" id="successAlert"></div>
            <div class="alert-box alert-error" id="errorAlert"></div>
            <div class="alert-box alert-info" id="infoAlert"></div>

            <!-- Job Form -->
            <form id="addJobForm" method="POST" action="AddJob" onsubmit="return validateFormSubmit(event)">
                <!-- CSRF Token -->
                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">

                <!-- Location & Functional Area Section -->
                <h3 class="section-header">Job Location & Category</h3>
                
                <div class="form-row">
                    <!-- Location -->
                    <div class="form-group">
                        <label for="location">Job Location <span class="required">*</span></label>
                        <select id="location" name="loc" required>
                            <option value="">-- Select Location --</option>
                            <option value="DELHI">Delhi</option>
                            <option value="BANGALORE">Bangalore</option>
                            <option value="MUMBAI">Mumbai</option>
                            <option value="HYDERABAD">Hyderabad</option>
                            <option value="PUNE">Pune</option>
                            <option value="CHENNAI">Chennai</option>
                            <option value="KOLKATA">Kolkata</option>
                            <option value="GURGAON">Gurgaon</option>
                            <option value="NOIDA">Noida</option>
                            <option value="KANPUR">Kanpur</option>
                        </select>
                        <div class="error-message" id="locationError"></div>
                        <div class="form-hint">Select the city where the job is located</div>
                    </div>

                    <!-- Functional Area -->
                    <div class="form-group">
                        <label for="functionalArea">Functional Area <span class="required">*</span></label>
                        <select id="functionalArea" name="area" required>
                            <option value="">-- Select Functional Area --</option>
                            <option value="Any">Any</option>
                            <option value="Automotive">Automotive</option>
                            <option value="Banking">Banking</option>
                            <option value="BioTechnology">BioTechnology</option>
                            <option value="Chemicals">Chemicals</option>
                            <option value="Construction">Construction</option>
                            <option value="Consumer Goods">Consumer Goods</option>
                            <option value="Education">Education</option>
                            <option value="Entertainment">Entertainment</option>
                            <option value="Insurance">Insurance</option>
                            <option value="BPO">BPO</option>
                            <option value="Hardware">Hardware</option>
                            <option value="Software">Software</option>
                        </select>
                        <div class="error-message" id="areaError"></div>
                        <div class="form-hint">Select the industry or functional area</div>
                    </div>
                </div>

                <!-- Job Title & Vacancy Section -->
                <h3 class="section-header">Job Position</h3>
                
                <div class="form-row">
                    <!-- Job Post -->
                    <div class="form-group">
                        <label for="jobPost">Job Title <span class="required">*</span></label>
                        <select id="jobPost" name="key" required>
                            <option value="">-- Select Job Title --</option>
                            <option value="Sales Executive">Sales Executive</option>
                            <option value="Teacher">Teacher</option>
                            <option value="Manager">Manager</option>
                            <option value="Accounting">Accounting</option>
                            <option value="Technician">Technician</option>
                            <option value="Software Professional">Software Professional</option>
                            <option value="Software Tester">Software Tester</option>
                            <option value="IT Professional">IT Professional</option>
                        </select>
                        <div class="error-message" id="keyError"></div>
                        <div class="form-hint">Select the job position or role</div>
                    </div>

                    <!-- Vacancy Count -->
                    <div class="form-group">
                        <label for="vacancy">Number of Vacancies <span class="required">*</span></label>
                        <input type="number" id="vacancy" name="vac" placeholder="Enter number of positions" 
                               min="1" max="999" required>
                        <div class="error-message" id="vacError"></div>
                        <div class="form-hint">Number of positions available (1-999)</div>
                    </div>
                </div>

                <!-- Skills & Salary Section -->
                <h3 class="section-header">Requirements & Compensation</h3>
                
                <div class="form-row full">
                    <!-- Skills Required -->
                    <div class="form-group">
                        <label for="skills">Skills Required <span class="required">*</span></label>
                        <textarea id="skills" name="skill" placeholder="e.g., Java, Python, Database Management, Communication" required></textarea>
                        <div class="error-message" id="skillError"></div>
                        <div class="form-hint">List key skills required for the position (comma-separated)</div>
                    </div>
                </div>

                <div class="form-row">
                    <!-- Salary -->
                    <div class="form-group">
                        <label for="salary">Salary (Annual) <span class="required">*</span></label>
                        <input type="text" id="salary" name="sal" placeholder="e.g., 5,00,000 - 10,00,000" required>
                        <div class="error-message" id="salError"></div>
                        <div class="form-hint">Enter salary range in your local currency</div>
                    </div>

                    <!-- Vacancy (Alternative) -->
                    <div class="form-group">
                        <label for="experience">Experience Required (Years) <span class="required">*</span></label>
                        <input type="text" id="experience" name="exp" placeholder="e.g., 2-5 years" required>
                        <div class="error-message" id="expError"></div>
                        <div class="form-hint">Required years of experience for this role</div>
                    </div>
                </div>

                <!-- Interview Details Section -->
                <h3 class="section-header">Interview Schedule</h3>
                
                <div class="form-row">
                    <!-- Interview Date -->
                    <div class="form-group">
                        <label for="interviewDate">Interview Date <span class="required">*</span></label>
                        <input type="date" id="interviewDate" name="ivdt" required>
                        <div class="error-message" id="ivdtError"></div>
                        <div class="form-hint">Date when interviews will be conducted</div>
                    </div>

                    <!-- Interview Time -->
                    <div class="form-group">
                        <label for="interviewTime">Interview Time <span class="required">*</span></label>
                        <input type="time" id="interviewTime" name="ivt" required>
                        <div class="error-message" id="ivtError"></div>
                        <div class="form-hint">Starting time for interviews (HH:MM format)</div>
                    </div>
                </div>

                <div class="form-row full">
                    <!-- Interview Location -->
                    <div class="form-group">
                        <label for="interviewPlace">Interview Location <span class="required">*</span></label>
                        <textarea id="interviewPlace" name="ivp" placeholder="Building name, street, city, postal code" required></textarea>
                        <div class="error-message" id="ivpError"></div>
                        <div class="form-hint">Complete address where interviews will be conducted</div>
                    </div>
                </div>

                <!-- Form Actions -->
                <div class="form-actions">
                    <button type="submit" id="submitBtn">Post Job</button>
                    <button type="reset">Reset Form</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        // ==================== VALIDATION FUNCTIONS ====================
        
        function validateLocation(location) {
            return location !== '' && location !== null;
        }
        
        function validateArea(area) {
            return area !== '' && area !== null;
        }
        
        function validateJobPost(jobPost) {
            return jobPost !== '' && jobPost !== null;
        }
        
        function validateVacancy(vacancy) {
            const num = parseInt(vacancy);
            return !isNaN(num) && num > 0 && num <= 999;
        }
        
        function validateSkills(skills) {
            return skills.trim().length >= 3;
        }
        
        function validateSalary(salary) {
            return salary.trim().length >= 3;
        }
        
        function validateExperience(exp) {
            return exp.trim().length >= 1;
        }
        
        function validateDate(date) {
            if (!date) return false;
            const selectedDate = new Date(date);
            const today = new Date();
            return selectedDate >= today;
        }
        
        function validateTime(time) {
            return time !== '' && /^([0-1][0-9]|2[0-3]):[0-5][0-9]$/.test(time);
        }
        
        function validateInterviewPlace(place) {
            return place.trim().length >= 5;
        }
        
        // ==================== EVENT LISTENERS ====================
        
        const form = document.getElementById('addJobForm');
        const inputs = form.querySelectorAll('input, select, textarea');
        
        inputs.forEach(input => {
            input.addEventListener('blur', function() {
                validateFieldOnBlur(this);
            });
            
            input.addEventListener('input', function() {
                if (this.classList.contains('error')) {
                    clearFieldError(this.id);
                }
            });
        });
        
        function validateFieldOnBlur(field) {
            const fieldId = field.id;
            const errorEl = document.getElementById(fieldId + 'Error');
            
            let isValid = true;
            let errorMsg = '';
            
            switch(fieldId) {
                case 'location':
                    isValid = validateLocation(field.value);
                    errorMsg = 'Please select a location';
                    break;
                case 'functionalArea':
                    isValid = validateArea(field.value);
                    errorMsg = 'Please select a functional area';
                    break;
                case 'jobPost':
                    isValid = validateJobPost(field.value);
                    errorMsg = 'Please select a job title';
                    break;
                case 'vacancy':
                    isValid = validateVacancy(field.value);
                    errorMsg = 'Please enter a valid number (1-999)';
                    break;
                case 'skills':
                    isValid = validateSkills(field.value);
                    errorMsg = 'Please enter at least 3 characters';
                    break;
                case 'salary':
                    isValid = validateSalary(field.value);
                    errorMsg = 'Please enter salary information';
                    break;
                case 'experience':
                    isValid = validateExperience(field.value);
                    errorMsg = 'Please enter experience requirement';
                    break;
                case 'interviewDate':
                    isValid = validateDate(field.value);
                    errorMsg = 'Please select a future date';
                    break;
                case 'interviewTime':
                    isValid = validateTime(field.value);
                    errorMsg = 'Please enter a valid time (HH:MM)';
                    break;
                case 'interviewPlace':
                    isValid = validateInterviewPlace(field.value);
                    errorMsg = 'Please enter a complete address (minimum 5 characters)';
                    break;
            }
            
            if (!isValid && field.value !== '') {
                showFieldError(fieldId, errorMsg);
            }
        }
        
        function showFieldError(fieldId, message) {
            const field = document.getElementById(fieldId);
            const errorEl = document.getElementById(fieldId + 'Error');
            
            field.classList.add('error');
            field.classList.remove('success');
            errorEl.textContent = '✗ ' + message;
            errorEl.classList.add('show');
        }
        
        function clearFieldError(fieldId) {
            const field = document.getElementById(fieldId);
            const errorEl = document.getElementById(fieldId + 'Error');
            
            field.classList.remove('error');
            errorEl.classList.remove('show');
        }
        
        // ==================== FORM SUBMISSION ====================
        
        function validateFormSubmit(event) {
            event.preventDefault();
            clearAllAlerts();
            
            let isValid = true;
            const formFields = [
                'location', 'functionalArea', 'jobPost', 'vacancy', 
                'skills', 'salary', 'experience', 'interviewDate', 
                'interviewTime', 'interviewPlace'
            ];
            
            formFields.forEach(fieldId => {
                const field = document.getElementById(fieldId);
                validateFieldOnBlur(field);
                if (field.classList.contains('error')) {
                    isValid = false;
                }
            });
            
            if (isValid) {
                form.submit();
            } else {
                showAlert('errorAlert', 'Please correct the errors above and try again.', 'error');
            }
            
            return false;
        }
        
        function showAlert(alertId, message, type) {
            const alertEl = document.getElementById(alertId);
            alertEl.textContent = message;
            alertEl.classList.add('show');
        }
        
        function clearAllAlerts() {
            const alerts = document.querySelectorAll('.alert-box');
            alerts.forEach(alert => alert.classList.remove('show'));
        }
    </script>
</body>
</html>
