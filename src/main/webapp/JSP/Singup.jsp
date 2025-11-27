<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>JobPortal - Create Account</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <style>
    .hero-gradient {
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
    }
    .btn-gradient {
      background: linear-gradient(90deg, #ff7e5f, #feb47b);
    }
    .glass-effect {
      background: rgba(255, 255, 255, 0.1);
      backdrop-filter: blur(10px);
      border: 1px solid rgba(255, 255, 255, 0.2);
    }
    .input-focus:focus {
      box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.2);
    }
    .progress-bar {
      height: 6px;
      background: linear-gradient(90deg, #6a11cb 0%, #2575fc 100%);
      transition: width 0.3s ease;
    }
    .form-step {
      transition: all 0.3s ease;
    }
    .password-strength-meter {
      height: 4px;
      border-radius: 2px;
      transition: all 0.3s ease;
    }
    .step-indicator {
      width: 32px;
      height: 32px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      font-weight: bold;
      transition: all 0.3s ease;
    }
    .step-indicator.active {
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
      color: white;
    }
    .step-indicator.completed {
      background: #10b981;
      color: white;
    }
    .floating-label {
      position: absolute;
      top: -10px;
      left: 12px;
      background: white;
      padding: 0 8px;
      font-size: 0.75rem;
      color: #6b7280;
      transition: all 0.2s ease;
    }
    .input-container {
      position: relative;
    }
    .input-container:focus-within .floating-label {
      color: #6a11cb;
      font-weight: 600;
    }
    .social-btn {
      transition: all 0.2s ease;
    }
    .social-btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    }
    .benefit-card {
      transition: all 0.3s ease;
    }
    .benefit-card:hover {
      transform: translateY(-5px);
    }
    .radio-option {
      transition: all 0.2s ease;
    }
    .radio-option.selected {
      border-color: #8b5cf6;
      background-color: #faf5ff;
    }
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(10px); }
      to { opacity: 1; transform: translateY(0); }
    }
    .fade-in {
      animation: fadeIn 0.5s ease forwards;
    }
    .shake {
      animation: shake 0.5s ease-in-out;
    }
    @keyframes shake {
      0%, 100% { transform: translateX(0); }
      25% { transform: translateX(-5px); }
      75% { transform: translateX(5px); }
    }
  </style>
</head>
<body class="bg-gray-50 min-h-screen flex flex-col">

  <!-- NAVBAR -->
<header
		class="bg-white shadow-sm sticky top-0 z-50 border-b border-gray-100">
		<div
			class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
			<a href="index.html" class="flex items-center space-x-2">
				<div
					class="w-10 h-10 rounded-full bg-primary-50 flex items-center justify-center">
					<i class="fas fa-briefcase text-primary-600 text-xl"></i>
				</div>
				<h1 class="text-2xl font-bold text-gray-800">JobPortal</h1>
			</a>
			<nav class="hidden md:flex space-x-6 text-gray-600 text-lg">
				<a href="Home.jsp"
					class="font-semibold text-primary-600 border-b-2 border-primary-600">Home</a>
				<a href="Featured_Jobs.jsp" class="hover:text-primary-600 transition">Jobs</a>
				<a href="companies.jsp" class="hover:text-primary-600 transition">Companies</a>
				<a href="profileuser.jsp" class="hover:text-primary-600 transition">Profile</a>
				<div class="relative group">
					<button class="flex items-center space-x-1 hover:text-primary-600">
						<i class="fas fa-user-circle"></i> <span>John Doe</span> <i
							class="fas fa-chevron-down text-sm"></i>
					</button>
					<div
						class="absolute right-0 mt-2 w-48 bg-white rounded-lg shadow-lg py-2 hidden group-hover:block border border-gray-100">
						<a href="dashboard.html"
							class="block px-4 py-2 text-gray-700 hover:bg-primary-50"><i
							class="fas fa-tachometer-alt mr-2"></i>Dashboard</a> <a
							href="profile.html"
							class="block px-4 py-2 text-gray-700 hover:bg-primary-50"><i
							class="fas fa-user-edit mr-2"></i>Edit Profile</a> <a
							href="applications.html"
							class="block px-4 py-2 text-gray-700 hover:bg-primary-50"><i
							class="fas fa-file-alt mr-2"></i>My Applications</a>
						<div class="border-t my-1"></div>
						<a href="index.html"
							class="block px-4 py-2 text-gray-700 hover:bg-primary-50"><i
							class="fas fa-sign-out-alt mr-2"></i>Logout</a>
					</div>
				</div>
			</nav>
			<button class="md:hidden text-gray-600 text-2xl">
				<i class="fas fa-bars"></i>
			</button>
		</div>
	</header>

  <!-- MAIN CONTENT -->
  <main class="flex-grow flex items-center justify-center py-12 px-4">
    <div class="max-w-6xl w-full grid grid-cols-1 lg:grid-cols-2 gap-12 items-center">
      
      <!-- Left Column - Sign Up Form -->
      <div class="bg-white rounded-2xl shadow-2xl p-8 md:p-12 w-full max-w-lg mx-auto fade-in">
        <div class="text-center mb-8">
          <h2 class="text-3xl md:text-4xl font-bold text-gray-800 mb-2">Create Your Account</h2>
          <p class="text-gray-600">Join thousands of professionals finding their dream careers</p>
          
          <!-- Progress Bar with Step Indicators -->
          <div class="mt-8 mb-6">
            <div class="flex justify-between items-center mb-2">
              <div class="flex flex-col items-center">
                <div class="step-indicator active">1</div>
                <span class="text-xs mt-1 text-gray-600">Account Type</span>
              </div>
              <div class="flex-1 h-1 bg-gray-200 mx-2">
                <div class="h-1 bg-gradient-to-r from-purple-600 to-indigo-600 transition-all duration-300" style="width: 0%;" id="progressLine1"></div>
              </div>
              <div class="flex flex-col items-center">
                <div class="step-indicator">2</div>
                <span class="text-xs mt-1 text-gray-600">Personal Info</span>
              </div>
              <div class="flex-1 h-1 bg-gray-200 mx-2">
                <div class="h-1 bg-gradient-to-r from-purple-600 to-indigo-600 transition-all duration-300" style="width: 0%;" id="progressLine2"></div>
              </div>
              <div class="flex flex-col items-center">
                <div class="step-indicator">3</div>
                <span class="text-xs mt-1 text-gray-600">Complete</span>
              </div>
            </div>
          </div>
        </div>

        <!-- Multi-step Form -->
        <form action="singUP.jsp" method="post" class="space-y-6" id="signupForm">
          
          <!-- Step 1: Account Type -->
          <div id="step1" class="form-step">
            <h3 class="text-xl font-semibold text-gray-800 mb-4">Choose Your Account Type</h3>
            
            <div class="grid grid-cols-1 gap-4 mb-6">
              <!-- Job Seeker Option -->
              <label class="relative flex cursor-pointer group">
                <input type="radio" name="accountType" value="job_seeker" class="sr-only peer" checked>
                <div class="flex items-center p-4 border-2 border-gray-300 rounded-lg w-full hover:border-purple-400 transition-all duration-200 peer-checked:border-purple-600 peer-checked:bg-purple-50">
                  <div class="w-12 h-12 rounded-full bg-purple-100 flex items-center justify-center mr-4">
                    <i class="fas fa-user-graduate text-purple-600 text-xl"></i>
                  </div>
                  <div class="flex-1">
                    <h4 class="font-semibold text-gray-800">Job Seeker</h4>
                    <p class="text-sm text-gray-600">Looking for employment opportunities</p>
                  </div>
                  <div class="w-6 h-6 rounded-full border-2 border-gray-300 flex items-center justify-center">
                    <div class="w-3 h-3 rounded-full bg-purple-600 scale-0 peer-checked:scale-100 transition-transform duration-200"></div>
                  </div>
                </div>
              </label>
              
              <!-- Employer Option -->
              <label class="relative flex cursor-pointer group">
                <input type="radio" name="accountType" value="employer" class="sr-only peer">
                <div class="flex items-center p-4 border-2 border-gray-300 rounded-lg w-full hover:border-purple-400 transition-all duration-200 peer-checked:border-purple-600 peer-checked:bg-purple-50">
                  <div class="w-12 h-12 rounded-full bg-blue-100 flex items-center justify-center mr-4">
                    <i class="fas fa-briefcase text-blue-600 text-xl"></i>
                  </div>
                  <div class="flex-1">
                    <h4 class="font-semibold text-gray-800">Employer</h4>
                    <p class="text-sm text-gray-600">Hiring talent for your organization</p>
                  </div>
                  <div class="w-6 h-6 rounded-full border-2 border-gray-300 flex items-center justify-center">
                    <div class="w-3 h-3 rounded-full bg-purple-600 scale-0 peer-checked:scale-100 transition-transform duration-200"></div>
                  </div>
                </div>
              </label>
            </div>
            
            <button type="button" class="w-full bg-gradient-to-r from-purple-600 to-indigo-600 text-white py-3 px-4 rounded-lg font-semibold hover:opacity-90 transition shadow-md next-step transform hover:-translate-y-0.5">
              Continue <i class="fas fa-arrow-right ml-2"></i>
            </button>
          </div>

          <!-- Step 2: Personal Information -->
          <div id="step2" class="form-step hidden">
            <h3 class="text-xl font-semibold text-gray-800 mb-4">Personal Information</h3>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
              <div class="input-container">
                <input 
                  type="text" 
                  name="firstName" 
                  id="firstName" 
                  class="w-full px-4 py-3 border border-gray-300 rounded-lg input-focus focus:outline-none focus:border-purple-500 transition" 
                  placeholder="John"
                  required
                >
                <label for="firstName" class="floating-label">First Name</label>
              </div>
              <div class="input-container">
                <input 
                  type="text" 
                  name="lastName" 
                  id="lastName" 
                  class="w-full px-4 py-3 border border-gray-300 rounded-lg input-focus focus:outline-none focus:border-purple-500 transition" 
                  placeholder="Doe"
                  required
                >
                <label for="lastName" class="floating-label">Last Name</label>
              </div>
            </div>
            
            <div class="mb-4">
              <label class="block text-gray-700 font-medium mb-3">Gender</label>
              <div class="grid grid-cols-2 gap-4">
                <!-- Male -->
                <label class="relative flex cursor-pointer group">
                  <input type="radio" name="gender" value="male" class="sr-only peer">
                  <div class="flex items-center justify-between p-4 border-2 border-gray-300 rounded-lg w-full hover:border-purple-400 transition-all duration-200 peer-checked:border-purple-600 peer-checked:bg-purple-50">
                    <div class="flex items-center">
                      <div class="w-10 h-10 rounded-full bg-blue-100 flex items-center justify-center mr-3">
                        <i class="fas fa-mars text-blue-600 text-lg"></i>
                      </div>
                      <span class="font-medium text-gray-800">Male</span>
                    </div>
                    <div class="w-6 h-6 rounded-full border-2 border-gray-300 flex items-center justify-center">
                      <div class="w-3 h-3 rounded-full bg-purple-600 scale-0 peer-checked:scale-100 transition-transform duration-200"></div>
                    </div>
                  </div>
                </label>
                
                <!-- Female -->
                <label class="relative flex cursor-pointer group">
                  <input type="radio" name="gender" value="female" class="sr-only peer">
                  <div class="flex items-center justify-between p-4 border-2 border-gray-300 rounded-lg w-full hover:border-purple-400 transition-all duration-200 peer-checked:border-purple-600 peer-checked:bg-purple-50">
                    <div class="flex items-center">
                      <div class="w-10 h-10 rounded-full bg-pink-100 flex items-center justify-center mr-3">
                        <i class="fas fa-venus text-pink-600 text-lg"></i>
                      </div>
                      <span class="font-medium text-gray-800">Female</span>
                    </div>
                    <div class="w-6 h-6 rounded-full border-2 border-gray-300 flex items-center justify-center">
                      <div class="w-3 h-3 rounded-full bg-purple-600 scale-0 peer-checked:scale-100 transition-transform duration-200"></div>
                    </div>
                  </div>
                </label>
                
                <!-- Non-binary -->
                <label class="relative flex cursor-pointer group">
                  <input type="radio" name="gender" value="non-binary" class="sr-only peer">
                  <div class="flex items-center justify-between p-4 border-2 border-gray-300 rounded-lg w-full hover:border-purple-400 transition-all duration-200 peer-checked:border-purple-600 peer-checked:bg-purple-50">
                    <div class="flex items-center">
                      <div class="w-10 h-10 rounded-full bg-purple-100 flex items-center justify-center mr-3">
                        <i class="fas fa-transgender text-purple-600 text-lg"></i>
                      </div>
                      <span class="font-medium text-gray-800">Non-binary</span>
                    </div>
                    <div class="w-6 h-6 rounded-full border-2 border-gray-300 flex items-center justify-center">
                      <div class="w-3 h-3 rounded-full bg-purple-600 scale-0 peer-checked:scale-100 transition-transform duration-200"></div>
                    </div>
                  </div>
                </label>
                
                <!-- Prefer not to say -->
                <label class="relative flex cursor-pointer group">
                  <input type="radio" name="gender" value="prefer-not-to-say" class="sr-only peer">
                  <div class="flex items-center justify-between p-4 border-2 border-gray-300 rounded-lg w-full hover:border-purple-400 transition-all duration-200 peer-checked:border-purple-600 peer-checked:bg-purple-50">
                    <div class="flex items-center">
                      <div class="w-10 h-10 rounded-full bg-gray-100 flex items-center justify-center mr-3">
                        <i class="fas fa-user-secret text-gray-600 text-lg"></i>
                      </div>
                      <span class="font-medium text-gray-800">Prefer not to say</span>
                    </div>
                    <div class="w-6 h-6 rounded-full border-2 border-gray-300 flex items-center justify-center">
                      <div class="w-3 h-3 rounded-full bg-purple-600 scale-0 peer-checked:scale-100 transition-transform duration-200"></div>
                    </div>
                  </div>
                </label>
              </div>
              <p class="text-xs text-gray-500 mt-2">This information helps us personalize your experience</p>
            </div>
            
            <div class="mb-4 input-container">
              <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <i class="fas fa-envelope text-gray-400"></i>
                </div>
                <input 
                  type="email" 
                  name="email" 
                  id="email" 
                  class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg input-focus focus:outline-none focus:border-purple-500 transition" 
                  placeholder="you@example.com"
                  required
                >
                <label for="email" class="floating-label">Email Address</label>
              </div>
            </div>
            
            <div class="mb-4">
              <label for="dob" class="block text-gray-700 font-medium mb-2">Date of Birth</label>
              <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <i class="fas fa-calendar-alt text-gray-400"></i>
                </div>
                <input 
                  type="date" 
                  name="dob" 
                  id="dob" 
                  class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg input-focus focus:outline-none focus:border-purple-500 transition" 
                  required
                  max="2005-12-31"
                >
              </div>
              <p class="text-xs text-gray-500 mt-1">You must be at least 18 years old to register</p>
            </div>
            
            <div class="mb-4 input-container">
              <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <i class="fas fa-phone text-gray-400"></i>
                </div>
                <input 
                  type="tel" 
                  name="phone" 
                  id="phone" 
                  class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg input-focus focus:outline-none focus:border-purple-500 transition" 
                  placeholder="+1 (555) 123-4567"
                >
                <label for="phone" class="floating-label">Phone Number</label>
              </div>
            </div>
            
            <div class="flex space-x-4">
              <button type="button" class="flex-1 border-2 border-gray-300 text-gray-700 py-3 px-4 rounded-lg font-semibold hover:bg-gray-50 transition prev-step">
                <i class="fas fa-arrow-left mr-2"></i> Back
              </button>
              <button type="button" class="flex-1 bg-gradient-to-r from-purple-600 to-indigo-600 text-white py-3 px-4 rounded-lg font-semibold hover:opacity-90 transition shadow-md next-step transform hover:-translate-y-0.5">
                Continue <i class="fas fa-arrow-right ml-2"></i>
              </button>
            </div>
          </div>

          <!-- Step 3: Security & Preferences -->
          <div id="step3" class="form-step hidden">
            <h3 class="text-xl font-semibold text-gray-800 mb-4">Security & Preferences</h3>
            
            <div class="mb-4">
              <div class="input-container">
                <div class="relative">
                  <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <i class="fas fa-lock text-gray-400"></i>
                  </div>
                  <input 
                    type="password" 
                    name="password" 
                    id="password" 
                    class="w-full pl-10 pr-10 py-3 border border-gray-300 rounded-lg input-focus focus:outline-none focus:border-purple-500 transition" 
                    placeholder="Create a strong password"
                    required
                  >
                  <label for="password" class="floating-label">Create Password</label>
                  <button type="button" class="absolute inset-y-0 right-0 pr-3 flex items-center toggle-password">
                    <i class="fas fa-eye text-gray-400 hover:text-gray-600"></i>
                  </button>
                </div>
              </div>
              <div class="mt-2">
                <div class="flex justify-between text-xs text-gray-500 mb-1">
                  <span>Password Strength:</span>
                  <span id="passwordStrengthText">Weak</span>
                </div>
                <div class="w-full bg-gray-200 rounded-full h-2">
                  <div id="passwordStrengthMeter" class="password-strength-meter rounded-full h-2 w-0 bg-red-500"></div>
                </div>
              </div>
            </div>
            
            <div class="mb-6 input-container">
              <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <i class="fas fa-lock text-gray-400"></i>
                </div>
                <input 
                  type="password" 
                  name="confirmPassword" 
                  id="confirmPassword" 
                  class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg input-focus focus:outline-none focus:border-purple-500 transition" 
                  placeholder="Confirm your password"
                  required
                >
                <label for="confirmPassword" class="floating-label">Confirm Password</label>
              </div>
              <div id="passwordMatchMessage" class="text-xs mt-1 hidden"></div>
            </div>
            
            <div class="mb-6">
              <label class="flex items-start">
                <input type="checkbox" name="terms" class="mt-1 mr-3 h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded" required>
                <span class="text-sm text-gray-700">
                  I agree to the <a href="#" class="text-purple-600 hover:text-purple-800 font-medium">Terms of Service</a> and <a href="#" class="text-purple-600 hover:text-purple-800 font-medium">Privacy Policy</a>
                </span>
              </label>
            </div>
            
            <div class="mb-6">
              <label class="flex items-start">
                <input type="checkbox" name="jobAlerts" class="mt-1 mr-3 h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded">
                <span class="text-sm text-gray-700">
                  Send me job alerts and career recommendations (optional)
                </span>
              </label>
            </div>
            
            <div class="flex space-x-4">
              <button type="button" class="flex-1 border-2 border-gray-300 text-gray-700 py-3 px-4 rounded-lg font-semibold hover:bg-gray-50 transition prev-step">
                <i class="fas fa-arrow-left mr-2"></i> Back
              </button>
              <button type="submit" class="flex-1 bg-gradient-to-r from-purple-600 to-indigo-600 text-white py-3 px-4 rounded-lg font-semibold hover:opacity-90 transition shadow-md transform hover:-translate-y-0.5">
                Create Account <i class="fas fa-check ml-2"></i>
              </button>
            </div>
          </div>
        </form>

        <!-- Divider -->
        <div class="relative flex items-center my-6">
          <div class="flex-grow border-t border-gray-300"></div>
          <span class="flex-shrink mx-4 text-gray-500">or sign up with</span>
          <div class="flex-grow border-t border-gray-300"></div>
        </div>

        <!-- Social Sign Up Buttons -->
        <div class="grid grid-cols-2 gap-4">
          <button type="button" class="flex items-center justify-center py-3 px-4 border border-gray-300 rounded-lg hover:bg-gray-50 transition social-btn">
            <i class="fab fa-google text-red-500 mr-2"></i>
            <span>Google</span>
          </button>
          <button type="button" class="flex items-center justify-center py-3 px-4 border border-gray-300 rounded-lg hover:bg-gray-50 transition social-btn">
            <i class="fab fa-linkedin text-blue-600 mr-2"></i>
            <span>LinkedIn</span>
          </button>
        </div>

        <!-- Login Link -->
        <div class="text-center mt-6">
          <p class="text-gray-600">
            Already have an account? 
            <a href="login.html" class="text-purple-600 font-semibold hover:text-purple-800 transition">Sign in</a>
          </p>
        </div>
      </div>

      <!-- Right Column - Info & Benefits -->
      <div class="hidden lg:block">
        <div class="hero-gradient rounded-2xl shadow-2xl p-10 text-white relative overflow-hidden fade-in">
          <div class="absolute top-0 left-0 w-full h-full opacity-10">
            <div class="absolute top-10 left-10 w-20 h-20 rounded-full bg-white"></div>
            <div class="absolute bottom-20 right-20 w-32 h-32 rounded-full bg-white"></div>
            <div class="absolute top-1/3 right-1/4 w-16 h-16 rounded-full bg-white"></div>
          </div>
          
          <div class="relative z-10">
            <h2 class="text-4xl font-bold mb-6">Why Join JobPortal?</h2>
            
            <div class="space-y-6 mb-8">
              <div class="flex items-start space-x-4 benefit-card">
                <div class="w-12 h-12 rounded-full bg-white bg-opacity-20 flex items-center justify-center flex-shrink-0">
                  <i class="fas fa-bolt text-xl"></i>
                </div>
                <div>
                  <h3 class="text-xl font-semibold mb-1">Quick Apply</h3>
                  <p class="text-white text-opacity-80">Apply to jobs with a single click using your profile</p>
                </div>
              </div>
              
              <div class="flex items-start space-x-4 benefit-card">
                <div class="w-12 h-12 rounded-full bg-white bg-opacity-20 flex items-center justify-center flex-shrink-0">
                  <i class="fas fa-bell text-xl"></i>
                </div>
                <div>
                  <h3 class="text-xl font-semibold mb-1">Smart Job Alerts</h3>
                  <p class="text-white text-opacity-80">Get notified about jobs that match your skills</p>
                </div>
              </div>
              
              <div class="flex items-start space-x-4 benefit-card">
                <div class="w-12 h-12 rounded-full bg-white bg-opacity-20 flex items-center justify-center flex-shrink-0">
                  <i class="fas fa-chart-line text-xl"></i>
                </div>
                <div>
                  <h3 class="text-xl font-semibold mb-1">Career Insights</h3>
                  <p class="text-white text-opacity-80">Track your applications and interview progress</p>
                </div>
              </div>
              
              <div class="flex items-start space-x-4 benefit-card">
                <div class="w-12 h-12 rounded-full bg-white bg-opacity-20 flex items-center justify-center flex-shrink-0">
                  <i class="fas fa-shield-alt text-xl"></i>
                </div>
                <div>
                  <h3 class="text-xl font-semibold mb-1">Profile Privacy</h3>
                  <p class="text-white text-opacity-80">Control who can see your profile and resume</p>
                </div>
              </div>
            </div>
            
            <div class="bg-white bg-opacity-10 rounded-xl p-6 backdrop-blur-sm">
              <h3 class="text-xl font-semibold mb-3">For Employers</h3>
              <ul class="space-y-2 text-white text-opacity-90">
                <li class="flex items-center">
                  <i class="fas fa-check mr-2 text-green-300"></i>
                  <span>Post jobs and reach qualified candidates</span>
                </li>
                <li class="flex items-center">
                  <i class="fas fa-check mr-2 text-green-300"></i>
                  <span>Advanced candidate filtering</span>
                </li>
                <li class="flex items-center">
                  <i class="fas fa-check mr-2 text-green-300"></i>
                  <span>Track application analytics</span>
                </li>
                <li class="flex items-center">
                  <i class="fas fa-check mr-2 text-green-300"></i>
                  <span>Schedule interviews directly</span>
                </li>
              </ul>
            </div>
          </div>
        </div>
      </div>
    </div>
  </main>

  <!-- FOOTER -->
  <footer class="bg-gradient-to-r from-purple-700 via-indigo-600 to-blue-500 text-white py-8 mt-auto">
    <div class="max-w-7xl mx-auto px-6">
      <div class="flex flex-col md:flex-row justify-between items-center">
        <div class="flex items-center space-x-2 mb-4 md:mb-0">
          <div class="w-8 h-8 rounded-full bg-white flex items-center justify-center">
            <i class="fas fa-briefcase text-purple-700"></i>
          </div>
          <h3 class="text-2xl font-bold">JobPortal</h3>
        </div>
        <div class="text-center md:text-right">
          <p class="text-gray-200">© 2025 JobPortal. All rights reserved.</p>
          <div class="mt-2 space-x-4">
            <a href="#" class="text-gray-200 hover:text-white transition">Privacy Policy</a>
            <a href="#" class="text-gray-200 hover:text-white transition">Terms of Service</a>
            <a href="#" class="text-gray-200 hover:text-white transition">Contact Us</a>
          </div>
        </div>
      </div>
    </div>
  </footer>

  <script>
    // Multi-step form functionality
    let currentStep = 1;
    const totalSteps = 3;
    
    // Update progress indicators
    function updateProgressIndicators() {
      document.querySelectorAll('.step-indicator').forEach((indicator, index) => {
        indicator.classList.remove('active', 'completed');
        if (index + 1 < currentStep) {
          indicator.classList.add('completed');
        } else if (index + 1 === currentStep) {
          indicator.classList.add('active');
        }
      });
      
      // Update progress lines
      if (currentStep >= 2) {
        document.getElementById('progressLine1').style.width = '100%';
      } else {
        document.getElementById('progressLine1').style.width = '0%';
      }
      
      if (currentStep >= 3) {
        document.getElementById('progressLine2').style.width = '100%';
      } else {
        document.getElementById('progressLine2').style.width = '0%';
      }
    }
    
    // Show current step
    function showStep(step) {
      document.querySelectorAll('.form-step').forEach((el, index) => {
        el.classList.toggle('hidden', index + 1 !== step);
      });
      currentStep = step;
      updateProgressIndicators();
    }
    
    // Next step buttons
    document.querySelectorAll('.next-step').forEach(button => {
      button.addEventListener('click', () => {
        if (validateStep(currentStep)) {
          if (currentStep < totalSteps) {
            showStep(currentStep + 1);
          }
        }
      });
    });
    
    // Previous step buttons
    document.querySelectorAll('.prev-step').forEach(button => {
      button.addEventListener('click', () => {
        if (currentStep > 1) {
          showStep(currentStep - 1);
        }
      });
    });
    
    // Toggle password visibility
    document.querySelectorAll('.toggle-password').forEach(button => {
      button.addEventListener('click', function() {
        const passwordInput = this.parentElement.querySelector('input');
        const icon = this.querySelector('i');
        
        if (passwordInput.type === 'password') {
          passwordInput.type = 'text';
          icon.classList.remove('fa-eye');
          icon.classList.add('fa-eye-slash');
        } else {
          passwordInput.type = 'password';
          icon.classList.remove('fa-eye-slash');
          icon.classList.add('fa-eye');
        }
      });
    });
    
    // Password strength checker
    const passwordInput = document.getElementById('password');
    const passwordStrengthMeter = document.getElementById('passwordStrengthMeter');
    const passwordStrengthText = document.getElementById('passwordStrengthText');
    
    if (passwordInput) {
      passwordInput.addEventListener('input', function() {
        const password = this.value;
        let strength = 0;
        let meterWidth = 0;
        let strengthText = 'Weak';
        let meterColor = 'bg-red-500';
        
        // Check password length
        if (password.length >= 8) strength++;
        
        // Check for lowercase letters
        if (/[a-z]/.test(password)) strength++;
        
        // Check for uppercase letters
        if (/[A-Z]/.test(password)) strength++;
        
        // Check for numbers
        if (/[0-9]/.test(password)) strength++;
        
        // Check for special characters
        if (/[^A-Za-z0-9]/.test(password)) strength++;
        
        // Determine strength level
        if (strength <= 2) {
          meterWidth = 33;
          strengthText = 'Weak';
          meterColor = 'bg-red-500';
        } else if (strength <= 4) {
          meterWidth = 66;
          strengthText = 'Medium';
          meterColor = 'bg-yellow-500';
        } else {
          meterWidth = 100;
          strengthText = 'Strong';
          meterColor = 'bg-green-500';
        }
        
        // Update meter
        passwordStrengthMeter.style.width = `${meterWidth}%`;
        passwordStrengthMeter.className = `password-strength-meter rounded-full h-2 ${meterColor}`;
        passwordStrengthText.textContent = strengthText;
      });
    }
    
    // Password confirmation check
    const confirmPasswordInput = document.getElementById('confirmPassword');
    const passwordMatchMessage = document.getElementById('passwordMatchMessage');
    
    if (confirmPasswordInput) {
      confirmPasswordInput.addEventListener('input', function() {
        const password = passwordInput.value;
        const confirmPassword = this.value;
        
        if (confirmPassword === '') {
          passwordMatchMessage.classList.add('hidden');
          return;
        }
        
        if (password === confirmPassword) {
          passwordMatchMessage.textContent = 'Passwords match!';
          passwordMatchMessage.className = 'text-xs mt-1 text-green-600';
          passwordMatchMessage.classList.remove('hidden');
        } else {
          passwordMatchMessage.textContent = 'Passwords do not match';
          passwordMatchMessage.className = 'text-xs mt-1 text-red-600';
          passwordMatchMessage.classList.remove('hidden');
        }
      });
    }
    
    // Form validation for each step
    function validateStep(step) {
      let isValid = true;
      const errorFields = [];
      
      if (step === 1) {
        // Validate account type selection
        const accountType = document.querySelector('input[name="accountType"]:checked');
        if (!accountType) {
          isValid = false;
          document.querySelectorAll('.account-option').forEach(option => {
            option.classList.add('shake');
            setTimeout(() => option.classList.remove('shake'), 500);
          });
        }
      }
      
      if (step === 2) {
        const firstName = document.getElementById('firstName');
        const lastName = document.getElementById('lastName');
        const email = document.getElementById('email');
        const dob = document.getElementById('dob');
        
        if (!firstName.value.trim()) {
          markInvalid(firstName);
          errorFields.push(firstName);
          isValid = false;
        } else {
          markValid(firstName);
        }
        
        if (!lastName.value.trim()) {
          markInvalid(lastName);
          errorFields.push(lastName);
          isValid = false;
        } else {
          markValid(lastName);
        }
        
        if (!email.value.trim() || !isValidEmail(email.value)) {
          markInvalid(email);
          errorFields.push(email);
          isValid = false;
        } else {
          markValid(email);
        }
        
        if (!dob.value) {
          markInvalid(dob);
          errorFields.push(dob);
          isValid = false;
        } else {
          // Check if user is at least 18 years old
          const birthDate = new Date(dob.value);
          const today = new Date();
          let age = today.getFullYear() - birthDate.getFullYear();
          const monthDiff = today.getMonth() - birthDate.getMonth();
          
          if (monthDiff < 0 || (monthDiff === 0 && today.getDate() < birthDate.getDate())) {
            age--;
          }
          
          if (age < 18) {
            markInvalid(dob);
            errorFields.push(dob);
            isValid = false;
            alert('You must be at least 18 years old to register.');
          } else {
            markValid(dob);
          }
        }
        
        // Validate gender selection
        const gender = document.querySelector('input[name="gender"]:checked');
        if (!gender) {
          isValid = false;
          document.querySelectorAll('.gender-option').forEach(option => {
            option.classList.add('shake');
            setTimeout(() => option.classList.remove('shake'), 500);
          });
        }
      }
      
      if (step === 3) {
        const password = document.getElementById('password');
        const confirmPassword = document.getElementById('confirmPassword');
        const termsCheckbox = document.querySelector('input[name="terms"]');
        
        if (password.value.length < 8) {
          markInvalid(password);
          errorFields.push(password);
          isValid = false;
        } else {
          markValid(password);
        }
        
        if (confirmPassword.value !== password.value) {
          markInvalid(confirmPassword);
          errorFields.push(confirmPassword);
          isValid = false;
        } else {
          markValid(confirmPassword);
        }
        
        if (!termsCheckbox.checked) {
          termsCheckbox.parentElement.classList.add('text-red-600');
          isValid = false;
        } else {
          termsCheckbox.parentElement.classList.remove('text-red-600');
        }
      }
      
      // Add shake animation to error fields
      errorFields.forEach(field => {
        field.classList.add('shake');
        setTimeout(() => field.classList.remove('shake'), 500);
      });
      
      return isValid;
    }
    
    function markInvalid(element) {
      element.classList.add('border-red-500');
      element.classList.remove('border-gray-300');
    }
    
    function markValid(element) {
      element.classList.remove('border-red-500');
      element.classList.add('border-gray-300');
    }
    
    function isValidEmail(email) {
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      return emailRegex.test(email);
    }
    
    // Initialize everything when DOM is loaded
    document.addEventListener('DOMContentLoaded', function() {
      // Initialize progress indicators
      updateProgressIndicators();
    });
  </script>

</body>
</html>