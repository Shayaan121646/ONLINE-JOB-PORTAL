<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account - Job Portal</title>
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
        
        .container {
            background: white;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 450px;
        }
        
        h1 {
            color: #333;
            text-align: center;
            margin-bottom: 10px;
            font-size: 28px;
        }
        
        .subtitle {
            color: #666;
            text-align: center;
            margin-bottom: 30px;
            font-size: 14px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
            font-size: 14px;
        }
        
        input, select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            transition: border-color 0.3s;
        }
        
        input:focus, select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 5px rgba(102, 126, 234, 0.3);
        }
        
        input.error {
            border-color: #e74c3c;
            background-color: #fadbd8;
        }
        
        .error-message {
            color: #e74c3c;
            font-size: 12px;
            margin-top: 5px;
            display: none;
        }
        
        .error-message.show {
            display: block;
        }
        
        button {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        
        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .login-link {
            text-align: center;
            margin-top: 20px;
            color: #666;
            font-size: 14px;
        }
        
        .login-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
        }
        
        .alert {
            padding: 15px;
            border-radius: 4px;
            margin-bottom: 20px;
            display: none;
        }
        
        .alert.success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
            display: block;
        }
        
        .alert.error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            display: block;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Create Account</h1>
        <p class="subtitle">By creating an account you agree to our <a href="#" style="color: #667eea;">Terms & Privacy</a></p>
        
        <!-- Alert Messages -->
        <c:if test="${not empty successMessage}">
            <div class="alert success">${successMessage}</div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert error">${errorMessage}</div>
        </c:if>
        
        <form id="registrationForm" method="POST" action="${pageContext.request.contextPath}/register" onsubmit="return validateForm()">
            <!-- CSRF Token -->
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
            
            <!-- Full Name -->
            <div class="form-group">
                <label for="fullName">Full Name *</label>
                <input type="text" id="fullName" name="fullName" placeholder="Enter your full name"
                    required minlength="3" maxlength="100" pattern="^[a-zA-Z\s]+$">
                <div class="error-message" id="fullNameError"></div>
            </div>
            
            <!-- Email -->
            <div class="form-group">
                <label for="email">Email Address *</label>
                <input type="email" id="email" name="email" placeholder="example@domain.com"
                    required maxlength="100">
                <div class="error-message" id="emailError"></div>
            </div>
            
            <!-- Phone -->
            <div class="form-group">
                <label for="phone">Phone Number *</label>
                <input type="tel" id="phone" name="phone" placeholder="10-digit phone number"
                    required pattern="^[0-9]{10}$" maxlength="10">
                <div class="error-message" id="phoneError"></div>
            </div>
            
            <!-- User Type -->
            <div class="form-group">
                <label for="userType">I am a *</label>
                <select id="userType" name="userType" required>
                    <option value="">-- Select User Type --</option>
                    <option value="jobseeker">Job Seeker</option>
                    <option value="recruiter">Recruiter/Company</option>
                </select>
                <div class="error-message" id="userTypeError"></div>
            </div>
            
            <!-- Password -->
            <div class="form-group">
                <label for="password">Password *</label>
                <input type="password" id="password" name="password" placeholder="Minimum 8 characters"
                    required minlength="8" maxlength="50">
                <div class="error-message" id="passwordError"></div>
                <small style="color: #666; margin-top: 5px; display: block;">
                    Must contain: uppercase, lowercase, number, and special character
                </small>
            </div>
            
            <!-- Confirm Password -->
            <div class="form-group">
                <label for="confirmPassword">Confirm Password *</label>
                <input type="password" id="confirmPassword" name="confirmPassword" 
                    placeholder="Re-enter your password" required minlength="8" maxlength="50">
                <div class="error-message" id="confirmPasswordError"></div>
            </div>
            
            <!-- Terms & Conditions -->
            <div class="form-group">
                <label>
                    <input type="checkbox" id="terms" name="terms" required>
                    I agree to Terms & Privacy Policy *
                </label>
                <div class="error-message" id="termsError"></div>
            </div>
            
            <button type="submit">Create Account</button>
            
            <div class="login-link">
                Already have an account? <a href="${pageContext.request.contextPath}/login">Sign In</a>
            </div>
        </form>
    </div>
    
    <script>
        // Email validation regex
        const EMAIL_REGEX = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        
        // Password strength validation
        function isStrongPassword(password) {
            const hasUpperCase = /[A-Z]/.test(password);
            const hasLowerCase = /[a-z]/.test(password);
            const hasNumber = /\d/.test(password);
            const hasSpecialChar = /[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]/.test(password);
            return hasUpperCase && hasLowerCase && hasNumber && hasSpecialChar;
        }
        
        // Form validation
        function validateForm() {
            clearAllErrors();
            let isValid = true;
            
            const fullName = document.getElementById('fullName').value.trim();
            const email = document.getElementById('email').value.trim();
            const phone = document.getElementById('phone').value.trim();
            const userType = document.getElementById('userType').value;
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const termsChecked = document.getElementById('terms').checked;
            
            // Validate Full Name
            if (!fullName) {
                showError('fullNameError', 'Full name is required');
                isValid = false;
            } else if (!/^[a-zA-Z\s]+$/.test(fullName)) {
                showError('fullNameError', 'Name can only contain letters and spaces');
                isValid = false;
            }
            
            // Validate Email
            if (!email) {
                showError('emailError', 'Email is required');
                isValid = false;
            } else if (!EMAIL_REGEX.test(email)) {
                showError('emailError', 'Invalid email format');
                isValid = false;
            }
            
            // Validate Phone
            if (!phone || !/^\d{10}$/.test(phone)) {
                showError('phoneError', 'Phone must be exactly 10 digits');
                isValid = false;
            }
            
            // Validate User Type
            if (!userType) {
                showError('userTypeError', 'Please select a user type');
                isValid = false;
            }
            
            // Validate Password
            if (!password) {
                showError('passwordError', 'Password is required');
                isValid = false;
            } else if (password.length < 8) {
                showError('passwordError', 'Password must be at least 8 characters');
                isValid = false;
            } else if (!isStrongPassword(password)) {
                showError('passwordError', 'Password must contain uppercase, lowercase, number, and special character');
                isValid = false;
            }
            
            // Validate Confirm Password
            if (confirmPassword !== password) {
                showError('confirmPasswordError', 'Passwords do not match');
                isValid = false;
            }
            
            // Validate Terms
            if (!termsChecked) {
                showError('termsError', 'You must agree to the terms and conditions');
                isValid = false;
            }
            
            return isValid;
        }
        
        function showError(elementId, message) {
            const errorElement = document.getElementById(elementId);
            const inputElement = elementId.replace('Error', '');
            const input = document.getElementById(inputElement);
            
            if (errorElement) {
                errorElement.textContent = message;
                errorElement.classList.add('show');
            }
            if (input) {
                input.classList.add('error');
            }
        }
        
        function clearAllErrors() {
            const errorElements = document.querySelectorAll('.error-message');
            const inputElements = document.querySelectorAll('input, select');
            
            errorElements.forEach(el => el.classList.remove('show'));
            inputElements.forEach(el => el.classList.remove('error'));
        }
        
        // Real-time validation
        document.getElementById('email').addEventListener('blur', function() {
            if (this.value && !EMAIL_REGEX.test(this.value)) {
                showError('emailError', 'Invalid email format');
            } else {
                document.getElementById('emailError').classList.remove('show');
                this.classList.remove('error');
            }
        });
        
        document.getElementById('password').addEventListener('change', function() {
            if (this.value && !isStrongPassword(this.value)) {
                showError('passwordError', 'Password does not meet strength requirements');
            } else if (this.value) {
                document.getElementById('passwordError').classList.remove('show');
                this.classList.remove('error');
            }
        });
        
        document.getElementById('confirmPassword').addEventListener('blur', function() {
            const password = document.getElementById('password').value;
            if (this.value && password !== this.value) {
                showError('confirmPasswordError', 'Passwords do not match');
            } else if (this.value) {
                document.getElementById('confirmPasswordError').classList.remove('show');
                this.classList.remove('error');
            }
        });
    </script>
</body>
</html>
