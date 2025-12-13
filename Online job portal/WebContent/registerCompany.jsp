<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Company Registration - Job Portal</title>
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
        
        .signup-container {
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
            max-width: 500px;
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
        
        input {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e0e0e0;
            border-radius: 6px;
            font-size: 15px;
            font-family: 'Segoe UI', sans-serif;
            transition: all 0.3s ease;
            background-color: #f9f9f9;
        }
        
        input:focus {
            outline: none;
            border-color: #667eea;
            background-color: white;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }
        
        input.error {
            border-color: #e74c3c;
            background-color: #fadbd8;
        }
        
        input.error:focus {
            box-shadow: 0 0 0 4px rgba(231, 76, 60, 0.1);
        }
        
        input.success {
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
        
        .success-message {
            color: #27ae60;
            font-size: 12px;
            margin-top: 6px;
            display: none;
            animation: slideDown 0.3s ease-out;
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
        
        .password-strength {
            margin-top: 8px;
            display: none;
        }
        
        .password-strength.show {
            display: block;
        }
        
        .strength-bar {
            height: 4px;
            background-color: #e0e0e0;
            border-radius: 2px;
            overflow: hidden;
            margin-bottom: 6px;
        }
        
        .strength-fill {
            height: 100%;
            width: 0%;
            transition: width 0.3s ease, background-color 0.3s ease;
            background-color: #e74c3c;
        }
        
        .strength-fill.weak {
            width: 25%;
            background-color: #e74c3c;
        }
        
        .strength-fill.fair {
            width: 50%;
            background-color: #f39c12;
        }
        
        .strength-fill.good {
            width: 75%;
            background-color: #f1c40f;
        }
        
        .strength-fill.strong {
            width: 100%;
            background-color: #27ae60;
        }
        
        .strength-text {
            font-size: 12px;
            font-weight: 600;
            display: flex;
            justify-content: space-between;
        }
        
        .strength-label {
            color: #666;
        }
        
        .strength-value {
            color: #667eea;
        }
        
        .password-requirements {
            margin-top: 8px;
            font-size: 12px;
            color: #666;
        }
        
        .requirement {
            display: flex;
            align-items: center;
            gap: 6px;
            margin-top: 4px;
        }
        
        .requirement-icon {
            display: inline-block;
            width: 16px;
            height: 16px;
            border-radius: 50%;
            border: 2px solid #e0e0e0;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 10px;
            transition: all 0.3s ease;
        }
        
        .requirement.met .requirement-icon {
            border-color: #27ae60;
            background-color: #27ae60;
            color: white;
        }
        
        .requirement-text {
            color: #666;
            transition: color 0.3s ease;
        }
        
        .requirement.met .requirement-text {
            color: #27ae60;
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
            margin-top: 30px;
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
        
        .login-link {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #666;
        }
        
        .login-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s;
        }
        
        .login-link a:hover {
            color: #764ba2;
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
        
        .form-divider {
            text-align: center;
            margin: 20px 0;
            position: relative;
            color: #999;
            font-size: 12px;
        }
        
        .form-divider::before {
            content: '';
            position: absolute;
            left: 0;
            top: 50%;
            width: 100%;
            height: 1px;
            background: #e0e0e0;
            z-index: 1;
        }
        
        .form-divider span {
            background: white;
            padding: 0 10px;
            position: relative;
            z-index: 2;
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
            
            input {
                font-size: 16px;
            }
        }
    </style>
</head>
<body>
    <div class="signup-container">
        <!-- Header Section -->
        <div class="header-section">
            <h1>Register Your Company</h1>
            <p>Join our platform and start hiring top talent</p>
            <p class="subtitle">Create your company account to post jobs and find qualified candidates</p>
        </div>
        
        <!-- Form Container -->
        <div class="form-container">
            <div class="form-wrapper">
                <!-- Alert Messages -->
                <div class="alert-box" id="successAlert"></div>
                <div class="alert-box" id="errorAlert"></div>
                
                <!-- Registration Form -->
                <form id="companyRegistrationForm" method="POST" action="RegisterCompany" onsubmit="return validateFormSubmit(event)">
                    <!-- CSRF Token (if applicable) -->
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    
                    <!-- Email Address -->
                    <div class="form-group">
                        <label for="email">Email Address *</label>
                        <input 
                            type="email" 
                            id="email" 
                            name="mail" 
                            placeholder="company@example.com"
                            required
                            maxlength="100"
                            autocomplete="email">
                        <div class="error-message" id="emailError"></div>
                        <div class="success-message" id="emailSuccess">✓ Valid email address</div>
                    </div>
                    
                    <!-- Company Name -->
                    <div class="form-group">
                        <label for="companyName">Company Name *</label>
                        <input 
                            type="text" 
                            id="companyName" 
                            name="username" 
                            placeholder="Enter your company name"
                            required
                            minlength="2"
                            maxlength="100"
                            pattern="^[a-zA-Z0-9\s\-\&\.,']+$">
                        <div class="error-message" id="companyNameError"></div>
                        <div class="success-message" id="companyNameSuccess">✓ Company name accepted</div>
                    </div>
                    
                    <!-- Website Address -->
                    <div class="form-group">
                        <label for="website">Website Address *</label>
                        <input 
                            type="url" 
                            id="website" 
                            name="web" 
                            placeholder="https://www.example.com"
                            required
                            maxlength="200"
                            pattern="https?://.+"
                            autocomplete="url">
                        <div class="error-message" id="websiteError"></div>
                        <div class="success-message" id="websiteSuccess">✓ Valid website URL</div>
                    </div>
                    
                    <!-- Password -->
                    <div class="form-group">
                        <label for="password">Password *</label>
                        <input 
                            type="password" 
                            id="password" 
                            name="passwd" 
                            placeholder="Create a strong password"
                            required
                            minlength="6"
                            maxlength="50"
                            autocomplete="new-password">
                        <div class="error-message" id="passwordError"></div>
                        
                        <!-- Password Strength Indicator -->
                        <div class="password-strength" id="passwordStrength">
                            <div class="strength-bar">
                                <div class="strength-fill" id="strengthFill"></div>
                            </div>
                            <div class="strength-text">
                                <span class="strength-label">Password Strength:</span>
                                <span class="strength-value" id="strengthValue">Weak</span>
                            </div>
                        </div>
                        
                        <!-- Password Requirements -->
                        <div class="password-requirements">
                            <div class="requirement" id="req-length">
                                <div class="requirement-icon">✓</div>
                                <span class="requirement-text">At least 6 characters</span>
                            </div>
                            <div class="requirement" id="req-uppercase">
                                <div class="requirement-icon">✓</div>
                                <span class="requirement-text">One uppercase letter (A-Z)</span>
                            </div>
                            <div class="requirement" id="req-lowercase">
                                <div class="requirement-icon">✓</div>
                                <span class="requirement-text">One lowercase letter (a-z)</span>
                            </div>
                            <div class="requirement" id="req-number">
                                <div class="requirement-icon">✓</div>
                                <span class="requirement-text">One number (0-9)</span>
                            </div>
                            <div class="requirement" id="req-special">
                                <div class="requirement-icon">✓</div>
                                <span class="requirement-text">One special character (!@#$%^&*)</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Submit Button -->
                    <button type="submit" class="submit-button" id="submitBtn">Register Company</button>
                </form>
                
                <!-- Divider -->
                <div class="form-divider">
                    <span>Already have an account?</span>
                </div>
                
                <!-- Login Link -->
                <div class="login-link">
                    <a href="login.jsp">Sign in to your account</a>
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
        
        // ==================== COMPANY NAME VALIDATION ====================
        function validateCompanyName(name) {
            const trimmed = name.trim();
            if (trimmed.length < 2 || trimmed.length > 100) {
                return false;
            }
            // Allow letters, numbers, spaces, hyphens, ampersands, periods, commas, apostrophes
            return /^[a-zA-Z0-9\s\-\&\.,']+$/.test(trimmed);
        }
        
        // ==================== WEBSITE VALIDATION ====================
        function validateWebsite(url) {
            try {
                const urlObj = new URL(url);
                return urlObj.protocol === 'http:' || urlObj.protocol === 'https:';
            } catch (e) {
                return false;
            }
        }
        
        // ==================== PASSWORD STRENGTH VALIDATION ====================
        function checkPasswordStrength(password) {
            const requirements = {
                length: password.length >= 6,
                uppercase: /[A-Z]/.test(password),
                lowercase: /[a-z]/.test(password),
                number: /\d/.test(password),
                special: /[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]/.test(password)
            };
            
            return requirements;
        }
        
        function getPasswordStrengthLevel(requirements) {
            const metCount = Object.values(requirements).filter(Boolean).length;
            if (metCount <= 1) return 'weak';
            if (metCount <= 2) return 'fair';
            if (metCount <= 3) return 'good';
            return 'strong';
        }
        
        function updatePasswordStrength(password) {
            const strengthDiv = document.getElementById('passwordStrength');
            const requirements = checkPasswordStrength(password);
            
            if (password.length === 0) {
                strengthDiv.classList.remove('show');
                return;
            }
            
            strengthDiv.classList.add('show');
            
            const level = getPasswordStrengthLevel(requirements);
            const strengthFill = document.getElementById('strengthFill');
            const strengthValue = document.getElementById('strengthValue');
            
            strengthFill.className = `strength-fill ${level}`;
            strengthValue.textContent = level.charAt(0).toUpperCase() + level.slice(1);
            
            // Update requirements
            updateRequirement('req-length', requirements.length);
            updateRequirement('req-uppercase', requirements.uppercase);
            updateRequirement('req-lowercase', requirements.lowercase);
            updateRequirement('req-number', requirements.number);
            updateRequirement('req-special', requirements.special);
        }
        
        function updateRequirement(id, met) {
            const element = document.getElementById(id);
            if (met) {
                element.classList.add('met');
            } else {
                element.classList.remove('met');
            }
        }
        
        // ==================== EVENT LISTENERS ====================
        const emailInput = document.getElementById('email');
        const companyInput = document.getElementById('companyName');
        const websiteInput = document.getElementById('website');
        const passwordInput = document.getElementById('password');
        const form = document.getElementById('companyRegistrationForm');
        
        // Email validation
        emailInput.addEventListener('blur', function() {
            const errorEl = document.getElementById('emailError');
            const successEl = document.getElementById('emailSuccess');
            
            if (this.value === '') {
                errorEl.classList.remove('show');
                successEl.classList.remove('show');
                this.classList.remove('error', 'success');
                return;
            }
            
            if (validateEmail(this.value)) {
                this.classList.remove('error');
                this.classList.add('success');
                errorEl.classList.remove('show');
                successEl.classList.add('show');
            } else {
                this.classList.remove('success');
                this.classList.add('error');
                errorEl.textContent = '✗ Please enter a valid email address';
                errorEl.classList.add('show');
                successEl.classList.remove('show');
            }
        });
        
        // Company name validation
        companyInput.addEventListener('blur', function() {
            const errorEl = document.getElementById('companyNameError');
            const successEl = document.getElementById('companyNameSuccess');
            
            if (this.value === '') {
                errorEl.classList.remove('show');
                successEl.classList.remove('show');
                this.classList.remove('error', 'success');
                return;
            }
            
            if (validateCompanyName(this.value)) {
                this.classList.remove('error');
                this.classList.add('success');
                errorEl.classList.remove('show');
                successEl.classList.add('show');
            } else {
                this.classList.remove('success');
                this.classList.add('error');
                errorEl.textContent = '✗ Company name must be 2-100 characters, alphanumeric with spaces allowed';
                errorEl.classList.add('show');
                successEl.classList.remove('show');
            }
        });
        
        // Website validation
        websiteInput.addEventListener('blur', function() {
            const errorEl = document.getElementById('websiteError');
            const successEl = document.getElementById('websiteSuccess');
            
            if (this.value === '') {
                errorEl.classList.remove('show');
                successEl.classList.remove('show');
                this.classList.remove('error', 'success');
                return;
            }
            
            if (validateWebsite(this.value)) {
                this.classList.remove('error');
                this.classList.add('success');
                errorEl.classList.remove('show');
                successEl.classList.add('show');
            } else {
                this.classList.remove('success');
                this.classList.add('error');
                errorEl.textContent = '✗ Please enter a valid URL (https://example.com)';
                errorEl.classList.add('show');
                successEl.classList.remove('show');
            }
        });
        
        // Password strength checking
        passwordInput.addEventListener('input', function() {
            updatePasswordStrength(this.value);
        });
        
        // ==================== FORM SUBMISSION ====================
        function validateFormSubmit(event) {
            event.preventDefault();
            clearAllAlerts();
            let isValid = true;
            
            // Validate email
            if (!emailInput.value.trim()) {
                showFieldError('emailError', 'Email address is required');
                isValid = false;
            } else if (!validateEmail(emailInput.value)) {
                showFieldError('emailError', 'Please enter a valid email address');
                isValid = false;
            }
            
            // Validate company name
            if (!companyInput.value.trim()) {
                showFieldError('companyNameError', 'Company name is required');
                isValid = false;
            } else if (!validateCompanyName(companyInput.value)) {
                showFieldError('companyNameError', 'Invalid company name format');
                isValid = false;
            }
            
            // Validate website
            if (!websiteInput.value.trim()) {
                showFieldError('websiteError', 'Website address is required');
                isValid = false;
            } else if (!validateWebsite(websiteInput.value)) {
                showFieldError('websiteError', 'Please enter a valid website URL');
                isValid = false;
            }
            
            // Validate password
            if (!passwordInput.value) {
                showFieldError('passwordError', 'Password is required');
                isValid = false;
            } else if (passwordInput.value.length < 6) {
                showFieldError('passwordError', 'Password must be at least 6 characters');
                isValid = false;
            } else {
                const requirements = checkPasswordStrength(passwordInput.value);
                if (!requirements.uppercase || !requirements.lowercase || !requirements.number) {
                    showFieldError('passwordError', 'Password must contain uppercase, lowercase, and numbers');
                    isValid = false;
                }
            }
            
            if (isValid) {
                // All validations passed, submit the form
                form.submit();
            }
            
            return false;
        }
        
        function showFieldError(elementId, message) {
            const errorEl = document.getElementById(elementId);
            errorEl.textContent = '✗ ' + message;
            errorEl.classList.add('show');
        }
        
        function clearAllAlerts() {
            const errorElements = document.querySelectorAll('.error-message');
            errorElements.forEach(el => el.classList.remove('show'));
        }
        
        // Prevent form submission on Enter key in password field
        passwordInput.addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                e.preventDefault();
                validateFormSubmit(e);
            }
        });
    </script>
</body>
</html>
