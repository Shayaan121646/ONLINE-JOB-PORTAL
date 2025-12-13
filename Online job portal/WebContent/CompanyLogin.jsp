<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Company Login - Job Portal</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .login-container {
            padding-top: 20px;
        }
        
        .header-section {
            text-align: center;
            margin-bottom: 40px;
            color: white;
        }
        
        .header-section h1 {
            font-family: 'Segoe UI', sans-serif;
            font-size: 42px;
            font-weight: 700;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.2);
        }
        
        .header-section p {
            font-family: 'Segoe UI', sans-serif;
            font-size: 18px;
            opacity: 0.95;
            margin-bottom: 5px;
        }
        
        .subtitle {
            font-size: 14px;
            opacity: 0.8;
        }
        
        .form-container {
            width: 100%;
            max-width: 450px;
            background-color: white;
            margin: 0 auto;
            border-radius: 12px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow: hidden;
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
        
        .form-wrapper {
            padding: 50px 40px;
        }
        
        form {
            width: 100%;
            display: flex;
            flex-direction: column;
        }
        
        .form-group {
            margin-bottom: 24px;
            position: relative;
        }
        
        .form-group:last-of-type {
            margin-bottom: 0;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 600;
            font-size: 14px;
        }
        
        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e0e0e0;
            border-radius: 6px;
            font-size: 15px;
            font-family: 'Segoe UI', sans-serif;
            transition: all 0.3s ease;
            background-color: #f9f9f9;
        }
        
        input[type="text"]:focus,
        input[type="password"]:focus {
            outline: none;
            border-color: #667eea;
            background-color: white;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }
        
        input[type="text"].error,
        input[type="password"].error {
            border-color: #e74c3c;
            background-color: #fadbd8;
        }
        
        input[type="text"].error:focus,
        input[type="password"].error:focus {
            box-shadow: 0 0 0 4px rgba(231, 76, 60, 0.1);
        }
        
        input[type="text"].success,
        input[type="password"].success {
            border-color: #27ae60;
            background-color: #d5f4e6;
        }
        
        input::placeholder {
            color: #aaa;
        }
        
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
        
        .remember-me {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 24px;
            font-size: 14px;
            color: #666;
        }
        
        .remember-me input[type="checkbox"] {
            width: 18px;
            height: 18px;
            cursor: pointer;
            accent-color: #667eea;
        }
        
        .remember-me label {
            margin: 0;
            font-weight: 400;
            cursor: pointer;
            color: #666;
        }
        
        .submit-button {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 20px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .submit-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }
        
        .submit-button:active {
            transform: translateY(0);
        }
        
        .submit-button:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }
        
        .footer-links {
            display: flex;
            flex-direction: column;
            gap: 12px;
            border-top: 1px solid #e0e0e0;
            padding-top: 20px;
        }
        
        .footer-link {
            text-align: center;
            font-size: 14px;
        }
        
        .footer-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s;
        }
        
        .footer-link a:hover {
            color: #764ba2;
            text-decoration: underline;
        }
        
        .divider {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 20px 0;
            color: #999;
            font-size: 12px;
        }
        
        .divider::before,
        .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: #e0e0e0;
        }
        
        .alert-box {
            padding: 15px;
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
        
        .alert-warning {
            background-color: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }
        
        .login-options {
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 13px;
        }
        
        .login-options a {
            color: #667eea;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .login-options a:hover {
            color: #764ba2;
        }
        
        .new-user-section {
            text-align: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
            color: #666;
            font-size: 14px;
        }
        
        .new-user-section a {
            color: #667eea;
            font-weight: 600;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .new-user-section a:hover {
            color: #764ba2;
            text-decoration: underline;
        }
        
        @media (max-width: 480px) {
            .form-wrapper {
                padding: 35px 25px;
            }
            
            .header-section h1 {
                font-size: 32px;
            }
            
            .header-section p {
                font-size: 16px;
            }
            
            input[type="text"],
            input[type="password"] {
                font-size: 16px;
            }
        }
    </style>
</head>
<body>
    <div class="login-container">
        <!-- Header Section -->
        <div class="header-section">
            <h1>Company Login</h1>
            <p>Welcome back!</p>
            <p class="subtitle">Sign in to your company account to manage jobs and applications</p>
        </div>
        
        <!-- Form Container -->
        <div class="form-container">
            <div class="form-wrapper">
                <!-- Alert Messages -->
                <div class="alert-box alert-success" id="successAlert"></div>
                <div class="alert-box alert-error" id="errorAlert"></div>
                
                <!-- Login Form -->
                <form id="companyLoginForm" method="POST" action="CompanyLogin" onsubmit="return validateFormSubmit(event)">
                    <!-- CSRF Token (if applicable) -->
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    
                    <!-- Email Address -->
                    <div class="form-group">
                        <label for="email">Email Address *</label>
                        <input 
                            type="text" 
                            id="email" 
                            name="mail" 
                            placeholder="company@example.com"
                            required
                            maxlength="100"
                            autocomplete="email">
                        <div class="error-message" id="emailError"></div>
                    </div>
                    
                    <!-- Password -->
                    <div class="form-group">
                        <label for="password">Password *</label>
                        <input 
                            type="password" 
                            id="password" 
                            name="passwd" 
                            placeholder="Enter your password"
                            required
                            maxlength="50"
                            autocomplete="current-password">
                        <div class="error-message" id="passwordError"></div>
                    </div>
                    
                    <!-- Remember Me -->
                    <div class="remember-me">
                        <input type="checkbox" id="rememberMe" name="rememberMe">
                        <label for="rememberMe">Keep me signed in on this device</label>
                    </div>
                    
                    <!-- Submit Button -->
                    <button type="submit" class="submit-button" id="submitBtn">Sign In</button>
                    
                    <!-- Login Options -->
                    <div class="login-options">
                        <a href="forgotPassword.jsp">Forgot your password?</a>
                        <a href="registerCompany.jsp">Create account</a>
                    </div>
                </form>
                
                <!-- New User Section -->
                <div class="new-user-section">
                    Don't have a company account yet?
                    <a href="registerCompany.jsp">Register here</a>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        // ==================== EMAIL VALIDATION ====================
        const EMAIL_REGEX = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        
        function validateEmail(email) {
            return EMAIL_REGEX.test(email);
        }
        
        // ==================== EVENT LISTENERS ====================
        const emailInput = document.getElementById('email');
        const passwordInput = document.getElementById('password');
        const form = document.getElementById('companyLoginForm');
        const rememberMe = document.getElementById('rememberMe');
        
        // Email validation on blur
        emailInput.addEventListener('blur', function() {
            const errorEl = document.getElementById('emailError');
            
            if (this.value === '') {
                errorEl.classList.remove('show');
                this.classList.remove('error');
                return;
            }
            
            if (validateEmail(this.value)) {
                this.classList.remove('error');
                errorEl.classList.remove('show');
            } else {
                this.classList.add('error');
                errorEl.textContent = '✗ Please enter a valid email address';
                errorEl.classList.add('show');
            }
        });
        
        // Password validation on input
        passwordInput.addEventListener('input', function() {
            const errorEl = document.getElementById('passwordError');
            
            if (this.value.length > 0) {
                this.classList.remove('error');
                errorEl.classList.remove('show');
            }
        });
        
        // Remember me - save preference
        rememberMe.addEventListener('change', function() {
            if (this.checked) {
                localStorage.setItem('rememberEmail', emailInput.value);
            } else {
                localStorage.removeItem('rememberEmail');
            }
        });
        
        // Load remembered email on page load
        window.addEventListener('load', function() {
            const savedEmail = localStorage.getItem('rememberEmail');
            if (savedEmail) {
                emailInput.value = savedEmail;
                rememberMe.checked = true;
            }
        });
        
        // ==================== FORM SUBMISSION ====================
        function validateFormSubmit(event) {
            event.preventDefault();
            clearAllErrors();
            let isValid = true;
            
            // Validate email
            if (!emailInput.value.trim()) {
                showFieldError('emailError', 'Email address is required');
                isValid = false;
            } else if (!validateEmail(emailInput.value)) {
                showFieldError('emailError', 'Please enter a valid email address');
                isValid = false;
            }
            
            // Validate password
            if (!passwordInput.value) {
                showFieldError('passwordError', 'Password is required');
                isValid = false;
            } else if (passwordInput.value.length < 1) {
                showFieldError('passwordError', 'Password cannot be empty');
                isValid = false;
            }
            
            if (isValid) {
                // All validations passed, submit the form
                form.submit();
            }
            
            return false;
        }
        
        function showFieldError(elementId, message) {
            const errorEl = document.getElementById(elementId);
            const inputElement = elementId.replace('Error', '');
            const input = document.getElementById(inputElement);
            
            errorEl.textContent = '✗ ' + message;
            errorEl.classList.add('show');
            input.classList.add('error');
        }
        
        function clearAllErrors() {
            const errorElements = document.querySelectorAll('.error-message');
            const inputElements = document.querySelectorAll('input[type="text"], input[type="password"]');
            
            errorElements.forEach(el => el.classList.remove('show'));
            inputElements.forEach(el => el.classList.remove('error'));
        }
        
        // Clear errors on input
        emailInput.addEventListener('input', function() {
            if (this.classList.contains('error')) {
                document.getElementById('emailError').classList.remove('show');
                this.classList.remove('error');
            }
        });
        
        passwordInput.addEventListener('input', function() {
            if (this.classList.contains('error')) {
                document.getElementById('passwordError').classList.remove('show');
                this.classList.remove('error');
            }
        });
        
        // Focus management
        emailInput.addEventListener('focus', function() {
            this.style.borderColor = '#667eea';
        });
        
        emailInput.addEventListener('blur', function() {
            if (!this.classList.contains('error')) {
                this.style.borderColor = '#e0e0e0';
            }
        });
    </script>
</body>
</html>
