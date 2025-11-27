<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>JobPortal - Find Your Dream Career</title>
<script src="https://cdn.tailwindcss.com"></script>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<script>
    tailwind.config = {
      theme: {
        extend: {
          colors: {
            primary: {
              50: '#f0f9ff',
              100: '#e0f2fe',
              200: '#bae6fd',
              300: '#7dd3fc',
              400: '#38bdf8',
              500: '#0ea5e9',
              600: '#0284c7',
              700: '#0369a1',
              800: '#075985',
              900: '#0c4a6e',
            },
            accent: {
              50: '#fdf4ff',
              100: '#fae8ff',
              200: '#f5d0fe',
              300: '#f0abfc',
              400: '#e879f9',
              500: '#d946ef',
              600: '#c026d3',
              700: '#a21caf',
              800: '#86198f',
              900: '#701a75',
            },
            success: {
              50: '#f0fdf4',
              100: '#dcfce7',
              200: '#bbf7d0',
              300: '#86efac',
              400: '#4ade80',
              500: '#22c55e',
              600: '#16a34a',
              700: '#15803d',
              800: '#166534',
              900: '#14532d',
            }
          },
          animation: {
            'fade-in': 'fadeIn 0.5s ease-in-out',
            'slide-up': 'slideUp 0.5s ease-out',
            'pulse-slow': 'pulse 3s infinite',
            'float': 'float 6s ease-in-out infinite',
            'bounce-slow': 'bounce 2s infinite',
          },
          keyframes: {
            fadeIn: {
              '0%': { opacity: '0' },
              '100%': { opacity: '1' },
            },
            slideUp: {
              '0%': { transform: 'translateY(20px)', opacity: '0' },
              '100%': { transform: 'translateY(0)', opacity: '1' },
            },
            float: {
              '0%, 100%': { transform: 'translateY(0)' },
              '50%': { transform: 'translateY(-10px)' },
            }
          }
        }
      }
    }
  </script>
<style>
/* Custom gradient colors - Light & Modern */
.hero-gradient {
	background: linear-gradient(135deg, #a5b4fc 0%, #818cf8 50%, #6366f1 100%);
}

.btn-gradient {
	background: linear-gradient(90deg, #6366f1, #8b5cf6);
}

.category-gradient {
	background: linear-gradient(135deg, #93c5fd 0%, #60a5fa 100%);
}

.stats-gradient {
	background: linear-gradient(135deg, #67e8f9 0%, #22d3ee 100%);
}

.featured-gradient {
	background: linear-gradient(135deg, #c7d2fe 0%, #a5b4fc 100%);
}

.card-hover {
	transition: all 0.3s ease;
}

.card-hover:hover {
	transform: translateY(-5px);
	box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px
		rgba(0, 0, 0, 0.04);
}

.text-shadow {
	text-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.glass-effect {
	background: rgba(255, 255, 255, 0.15);
	backdrop-filter: blur(10px);
	border: 1px solid rgba(255, 255, 255, 0.2);
}

.gradient-text {
	background: linear-gradient(90deg, #6366f1, #8b5cf6);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
}

/* Enhanced Search Styles */
.search-container {
	position: relative;
}

.search-suggestions {
	position: absolute;
	top: 100%;
	left: 0;
	right: 0;
	background: white;
	border-radius: 12px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
	max-height: 300px;
	overflow-y: auto;
	z-index: 1000;
	margin-top: 8px;
	display: none;
	border: 1px solid #e2e8f0;
}

.search-suggestions.active {
	display: block;
}

.suggestion-item {
	padding: 12px 16px;
	cursor: pointer;
	border-bottom: 1px solid #f1f5f9;
	transition: all 0.2s;
	display: flex;
	align-items: center;
}

.suggestion-item:hover {
	background-color: #f8fafc;
	transform: translateX(4px);
}

.suggestion-item:last-child {
	border-bottom: none;
}

.suggestion-category {
	font-size: 0.75rem;
	color: #64748b;
	font-weight: 600;
	padding: 8px 16px;
	background-color: #f8fafc;
	border-bottom: 1px solid #e2e8f0;
}

.search-filter-tag {
	display: inline-flex;
	align-items: center;
	background: rgba(255, 255, 255, 0.25);
	padding: 6px 12px;
	border-radius: 20px;
	margin: 4px;
	font-size: 0.875rem;
	cursor: pointer;
	transition: all 0.2s;
	border: 1px solid rgba(255, 255, 255, 0.3);
}

.search-filter-tag:hover {
	background: rgba(255, 255, 255, 0.4);
	transform: scale(1.05);
}

.search-filter-tag.active {
	background: white;
	color: #6366f1;
	border-color: #6366f1;
}

.advanced-search-panel {
	max-height: 0;
	overflow: hidden;
	transition: max-height 0.4s ease-out;
}

.advanced-search-panel.open {
	max-height: 500px;
}

.floating-element {
	animation: float 6s ease-in-out infinite;
}

.floating-element:nth-child(2) {
	animation-delay: 2s;
}

.floating-element:nth-child(3) {
	animation-delay: 4s;
}

/* Custom scrollbar */
::-webkit-scrollbar {
	width: 6px;
}

::-webkit-scrollbar-track {
	background: #f1f5f9;
	border-radius: 10px;
}

::-webkit-scrollbar-thumb {
	background: linear-gradient(135deg, #a5b4fc, #818cf8);
	border-radius: 10px;
}

::-webkit-scrollbar-thumb:hover {
	background: linear-gradient(135deg, #818cf8, #6366f1);
}

/* Enhanced job card styles */
.job-card {
	transition: all 0.3s ease;
	border-left: 4px solid transparent;
}

.job-card:hover {
	border-left-color: #6366f1;
	transform: translateY(-5px);
}

.company-logo {
	transition: transform 0.3s ease;
}

.job-card:hover .company-logo {
	transform: scale(1.1);
}

/* Enhanced category cards */
.category-card {
	position: relative;
	overflow: hidden;
	transition: all 0.3s ease;
}

.category-card::before {
	content: '';
	position: absolute;
	top: 0;
	left: -100%;
	width: 100%;
	height: 100%;
	background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2),
		transparent);
	transition: left 0.5s;
}

.category-card:hover::before {
	left: 100%;
}

/* Login Modal Styles */
.login-modal {
	position: fixed;
	inset: 0;
	background: rgba(0, 0, 0, 0.7);
	display: flex;
	align-items: center;
	justify-content: center;
	z-index: 10000;
	backdrop-filter: blur(8px);
}

.modal-content {
	background: white;
	border-radius: 20px;
	padding: 0;
	max-width: 440px;
	width: 90%;
	box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
	animation: modalSlideIn 0.4s ease-out;
}

@keyframes modalSlideIn {
	from {
		opacity: 0;
		transform: translateY(-30px) scale(0.95);
	}
	to {
		opacity: 1;
		transform: translateY(0) scale(1);
	}
}

.modal-header {
	background: linear-gradient(135deg, #6366f1, #8b5cf6);
	padding: 2rem;
	border-radius: 20px 20px 0 0;
	text-align: center;
	color: white;
	position: relative;
}

.modal-close {
	position: absolute;
	top: 1rem;
	right: 1rem;
	background: rgba(255, 255, 255, 0.2);
	border: none;
	color: white;
	width: 32px;
	height: 32px;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	cursor: pointer;
	transition: all 0.2s;
}

.modal-close:hover {
	background: rgba(255, 255, 255, 0.3);
	transform: scale(1.1);
}

.modal-body {
	padding: 2rem;
}

.form-group {
	margin-bottom: 1.5rem;
}

.form-label {
	display: block;
	margin-bottom: 0.5rem;
	font-weight: 500;
	color: #374151;
}

.form-input {
	width: 100%;
	padding: 0.75rem 1rem;
	border: 2px solid #e5e7eb;
	border-radius: 10px;
	font-size: 1rem;
	transition: all 0.2s;
}

.form-input:focus {
	outline: none;
	border-color: #6366f1;
	box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.1);
}

.password-toggle {
	position: absolute;
	right: 1rem;
	top: 50%;
	transform: translateY(-50%);
	background: none;
	border: none;
	color: #6b7280;
	cursor: pointer;
}

.password-container {
	position: relative;
}

.remember-forgot {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 1.5rem;
}

.remember-me {
	display: flex;
	align-items: center;
	gap: 0.5rem;
}

.forgot-password {
	color: #6366f1;
	text-decoration: none;
	font-size: 0.875rem;
}

.forgot-password:hover {
	text-decoration: underline;
}

.login-btn {
	width: 100%;
	padding: 0.875rem;
	background: linear-gradient(135deg, #6366f1, #8b5cf6);
	color: white;
	border: none;
	border-radius: 10px;
	font-size: 1rem;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.2s;
}

.login-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 10px 20px rgba(99, 102, 241, 0.3);
}

.divider {
	text-align: center;
	margin: 1.5rem 0;
	position: relative;
	color: #6b7280;
	font-size: 0.875rem;
}

.divider::before {
	content: '';
	position: absolute;
	top: 50%;
	left: 0;
	right: 0;
	height: 1px;
	background: #e5e7eb;
}

.divider span {
	background: white;
	padding: 0 1rem;
	position: relative;
}

.social-login {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 1rem;
	margin-bottom: 1.5rem;
}

.social-btn {
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 0.5rem;
	padding: 0.75rem;
	border: 2px solid #e5e7eb;
	border-radius: 10px;
	background: white;
	cursor: pointer;
	transition: all 0.2s;
	font-weight: 500;
}

.social-btn.google:hover {
	border-color: #db4437;
	background: #fef2f2;
}

.social-btn.linkedin:hover {
	border-color: #0077b5;
	background: #f0f9ff;
}

.signup-link {
	text-align: center;
	color: #6b7280;
	font-size: 0.875rem;
}

.signup-link a {
	color: #6366f1;
	text-decoration: none;
	font-weight: 500;
}

.signup-link a:hover {
	text-decoration: underline;
}
</style>
</head>
<body class="bg-slate-50 text-slate-800 font-sans overflow-x-hidden">

    <!-- Login Modal -->
    <div id="loginModal" class="login-modal">
        <div class="modal-content">
            <div class="modal-header">
                <button class="modal-close" onclick="closeLoginModal()">
                    <i class="fas fa-times"></i>
                </button>
                <div class="w-16 h-16 bg-white/20 rounded-full flex items-center justify-center mx-auto mb-4">
                    <i class="fas fa-briefcase text-white text-2xl"></i>
                </div>
                <h2 class="text-2xl font-bold">Welcome to JobPortal</h2>
                <p class="text-white/80 mt-2">Sign in to continue your job search</p>
            </div>
            
            <div class="modal-body">
                <form id="loginForm">
                    <div class="form-group">
                        <label class="form-label">Email Address</label>
                        <input type="email" class="form-input" placeholder="Enter your email" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Password</label>
                        <div class="password-container">
                            <input type="password" id="password" class="form-input" placeholder="Enter your password" required>
                            <button type="button" class="password-toggle" onclick="togglePassword()">
                                <i class="fas fa-eye"></i>
                            </button>
                        </div>
                    </div>
                    
                    <div class="remember-forgot">
                        <label class="remember-me">
                            <input type="checkbox" class="rounded text-indigo-600">
                            <span class="text-sm">Remember me</span>
                        </label>
                        <a href="#" class="forgot-password">Forgot password?</a>
                    </div>
                    
                    <button  onclick="singin()"    type="submit" class="login-btn">
                        <i class="fas fa-sign-in-alt mr-2"></i>
                        Sign In
                    </button>
                    
                    <div class="divider">
                        <span>or continue with</span>
                    </div>
                    
                    <div class="social-login">
                        <button type="button" class="social-btn google">
                            <i class="fab fa-google text-red-500"></i>
                            Google
                        </button>
                        <button type="button" class="social-btn linkedin">
                            <i class="fab fa-linkedin text-blue-600"></i>
                            LinkedIn
                        </button>
                    </div>
                    
                    <div  onclick="singup()"  class="signup-link">
                        Don't have an account? <a href="#">Sign up now</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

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

	<!-- HERO SECTION WITH ENHANCED SEARCH -->
	<section
		class="relative h-[600px] flex items-center justify-center hero-gradient text-white overflow-hidden">
		<div class="absolute inset-0 opacity-5 bg-white"></div>
		<div
			class="absolute top-10 left-10 w-20 h-20 rounded-full bg-white opacity-10 floating-element"></div>
		<div
			class="absolute bottom-20 right-20 w-32 h-32 rounded-full bg-white opacity-10 floating-element"></div>
		<div
			class="absolute top-1/3 right-1/4 w-16 h-16 rounded-full bg-white opacity-10 floating-element"></div>

		<div class="relative z-10 text-center px-6 max-w-4xl">
			<h2 class="text-5xl md:text-6xl font-extrabold text-shadow mb-6">
				Discover Your <span class="gradient-text">Dream Career</span>
			</h2>
			<p class="text-xl md:text-2xl mt-4 text-shadow mb-10">Find your
				perfect job match from thousands of opportunities</p>

			<!-- ENHANCED SEARCH BAR -->
			<div
				class="mt-10 bg-white/20 backdrop-blur-lg p-6 rounded-2xl shadow-2xl w-full max-w-4xl mx-auto border border-white/30">
				<div class="flex flex-col md:flex-row gap-4 mb-4">
					<!-- Job Search Input -->
					<div class="flex-1 search-container">
						<div
							class="flex items-center space-x-3 p-3 rounded-xl border border-white/40 bg-white/10 backdrop-blur-sm focus-within:bg-white/20 focus-within:border-white/60 transition-all">
							<i class="fas fa-search text-white/70"></i> <input type="text"
								id="job-search" placeholder="Job Title, Skills, or Company"
								class="flex-1 outline-none bg-transparent text-white placeholder-white/70"
								autocomplete="off" />
						</div>

						<!-- Search Suggestions -->
						<div id="search-suggestions" class="search-suggestions">
							<div class="suggestion-category">Popular Searches</div>
							<div class="suggestion-item" data-suggestion="Software Engineer">
								<i class="fas fa-laptop-code text-indigo-500 mr-3"></i> Software
								Engineer
							</div>
							<div class="suggestion-item" data-suggestion="Data Analyst">
								<i class="fas fa-chart-bar text-blue-500 mr-3"></i> Data Analyst
							</div>
							<div class="suggestion-item" data-suggestion="Product Manager">
								<i class="fas fa-tasks text-green-500 mr-3"></i> Product Manager
							</div>
							<div class="suggestion-item" data-suggestion="UX Designer">
								<i class="fas fa-palette text-pink-500 mr-3"></i> UX Designer
							</div>
						</div>
					</div>

					<!-- Location Input -->
					<div class="flex-1">
						<div
							class="flex items-center space-x-3 p-3 rounded-xl border border-white/40 bg-white/10 backdrop-blur-sm focus-within:bg-white/20 focus-within:border-white/60 transition-all">
							<i class="fas fa-map-marker-alt text-white/70"></i> <input
								type="text" id="location" placeholder="Location or Remote"
								class="flex-1 outline-none bg-transparent text-white placeholder-white/70" />
						</div>
					</div>

					<!-- Search Button -->
					<button id="search-btn"
						class="btn-gradient text-white px-8 py-4 rounded-xl hover:opacity-90 transition font-semibold flex items-center justify-center space-x-2 shadow-lg hover:shadow-xl transform hover:scale-105 transition-all duration-300">
						<i class="fas fa-search"></i> <span>Find Jobs</span>
					</button>
				</div>

				<!-- Quick Filter Tags -->
				<div class="flex flex-wrap justify-center gap-2 mb-4">
					<div class="search-filter-tag" data-filter="remote">
						<i class="fas fa-home mr-2"></i> Remote
					</div>
					<div class="search-filter-tag" data-filter="fulltime">
						<i class="fas fa-briefcase mr-2"></i> Full-time
					</div>
					<div class="search-filter-tag" data-filter="parttime">
						<i class="fas fa-clock mr-2"></i> Part-time
					</div>
					<div class="search-filter-tag" data-filter="internship">
						<i class="fas fa-graduation-cap mr-2"></i> Internship
					</div>
				</div>

				<!-- Advanced Search Toggle -->
				<div class="text-center">
					<button id="advanced-search-toggle"
						class="text-white/80 hover:text-white text-sm font-medium flex items-center justify-center space-x-2 mx-auto group">
						<span>Advanced Search</span> <i
							class="fas fa-chevron-down text-xs transition-transform group-hover:translate-y-1"
							id="advanced-chevron"></i>
					</button>
				</div>

				<!-- Advanced Search Panel -->
				<div id="advanced-search-panel" class="advanced-search-panel mt-4">
					<div
						class="grid grid-cols-1 md:grid-cols-3 gap-4 p-4 border-t border-white/30 pt-6">
						<div>
							<label class="block text-sm font-medium text-white/80 mb-2">Job
								Type</label> <select id="job-type"
								class="w-full p-3 rounded-xl border border-white/40 bg-white/10 text-white backdrop-blur-sm focus:bg-white/20 focus:border-white/60 transition-all">
								<option value="" class="text-slate-800">Any Type</option>
								<option value="fulltime" class="text-slate-800">Full-time</option>
								<option value="parttime" class="text-slate-800">Part-time</option>
								<option value="contract" class="text-slate-800">Contract</option>
								<option value="internship" class="text-slate-800">Internship</option>
							</select>
						</div>

						<div>
							<label class="block text-sm font-medium text-white/80 mb-2">Experience
								Level</label> <select id="experience-level"
								class="w-full p-3 rounded-xl border border-white/40 bg-white/10 text-white backdrop-blur-sm focus:bg-white/20 focus:border-white/60 transition-all">
								<option value="" class="text-slate-800">Any Level</option>
								<option value="entry" class="text-slate-800">Entry
									Level</option>
								<option value="mid" class="text-slate-800">Mid Level</option>
								<option value="senior" class="text-slate-800">Senior
									Level</option>
							</select>
						</div>

						<div>
							<label class="block text-sm font-medium text-white/80 mb-2">Salary
								Range</label> <select id="salary-range"
								class="w-full p-3 rounded-xl border border-white/40 bg-white/10 text-white backdrop-blur-sm focus:bg-white/20 focus:border-white/60 transition-all">
								<option value="" class="text-slate-800">Any Salary</option>
								<option value="0-50000" class="text-slate-800">$0 -
									$50,000</option>
								<option value="50000-80000" class="text-slate-800">$50,000
									- $80,000</option>
								<option value="80000-120000" class="text-slate-800">$80,000
									- $120,000</option>
								<option value="120000+" class="text-slate-800">$120,000+</option>
							</select>
						</div>
					</div>
				</div>
			</div>

			<!-- Popular Searches -->
			<div class="mt-8 flex flex-wrap justify-center gap-4 text-sm">
				<span
					class="glass-effect px-4 py-2 rounded-full hover:bg-white/25 transition cursor-pointer"
					data-search="Developer"> <i class="fas fa-code mr-2"></i>
					Developer
				</span> <span
					class="glass-effect px-4 py-2 rounded-full hover:bg-white/25 transition cursor-pointer"
					data-search="Designer"> <i class="fas fa-paint-brush mr-2"></i>
					Designer
				</span> <span
					class="glass-effect px-4 py-2 rounded-full hover:bg-white/25 transition cursor-pointer"
					data-search="Marketing"> <i class="fas fa-bullhorn mr-2"></i>
					Marketing
				</span> <span
					class="glass-effect px-4 py-2 rounded-full hover:bg-white/25 transition cursor-pointer"
					data-search="Data Science"> <i
					class="fas fa-chart-line mr-2"></i> Data Science
				</span>
			</div>
		</div>
	</section>

	<!-- STATS SECTION -->
	<section class="py-16 bg-white">
		<div class="max-w-7xl mx-auto px-6">
			<div class="grid grid-cols-2 md:grid-cols-4 gap-8">
				<div
					class="text-center p-6 rounded-2xl hover:bg-slate-50 transition-all duration-300 card-hover">
					<div class="text-4xl font-bold text-indigo-600 mb-2">50K+</div>
					<div class="text-slate-600">Active Jobs</div>
				</div>
				<div
					class="text-center p-6 rounded-2xl hover:bg-slate-50 transition-all duration-300 card-hover">
					<div class="text-4xl font-bold text-purple-600 mb-2">10K+</div>
					<div class="text-slate-600">Companies</div>
				</div>
				<div
					class="text-center p-6 rounded-2xl hover:bg-slate-50 transition-all duration-300 card-hover">
					<div class="text-4xl font-bold text-cyan-600 mb-2">200K+</div>
					<div class="text-slate-600">Candidates Hired</div>
				</div>
				<div
					class="text-center p-6 rounded-2xl hover:bg-slate-50 transition-all duration-300 card-hover">
					<div class="text-4xl font-bold text-emerald-600 mb-2">95%</div>
					<div class="text-slate-600">Success Rate</div>
				</div>
			</div>
		</div>
	</section>

	<!-- CATEGORIES -->
	<section class="py-16 px-6 max-w-7xl mx-auto">
		<div class="text-center mb-12">
			<h2 class="text-3xl md:text-4xl font-bold text-slate-800 mb-4">Explore
				Job Categories</h2>
			<p class="text-slate-600 max-w-2xl mx-auto">Browse opportunities
				that match your skills and interests</p>
		</div>
		<div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-6">
			<div
				class="category-gradient p-6 rounded-2xl shadow-lg card-hover cursor-pointer text-white relative overflow-hidden category-card">
				<div class="relative z-10">
					<i
						class="fas fa-laptop-code text-3xl mb-4 group-hover:scale-110 transition-transform duration-300"></i>
					<h3 class="text-xl font-semibold mb-2">IT & Software</h3>
					<p class="text-sm opacity-90">12,345 jobs</p>
				</div>
				<div
					class="absolute -bottom-4 -right-4 w-20 h-20 rounded-full bg-white opacity-10 group-hover:scale-150 transition-transform duration-500"></div>
			</div>
			<div
				class="bg-gradient-to-r from-cyan-400 to-blue-400 p-6 rounded-2xl shadow-lg card-hover cursor-pointer text-white relative overflow-hidden category-card">
				<div class="relative z-10">
					<i
						class="fas fa-chart-line text-3xl mb-4 group-hover:scale-110 transition-transform duration-300"></i>
					<h3 class="text-xl font-semibold mb-2">Marketing</h3>
					<p class="text-sm opacity-90">8,765 jobs</p>
				</div>
				<div
					class="absolute -bottom-4 -right-4 w-20 h-20 rounded-full bg-white opacity-10 group-hover:scale-150 transition-transform duration-500"></div>
			</div>
			<div
				class="bg-gradient-to-r from-violet-400 to-purple-400 p-6 rounded-2xl shadow-lg card-hover cursor-pointer text-white relative overflow-hidden category-card">
				<div class="relative z-10">
					<i
						class="fas fa-chart-pie text-3xl mb-4 group-hover:scale-110 transition-transform duration-300"></i>
					<h3 class="text-xl font-semibold mb-2">Finance</h3>
					<p class="text-sm opacity-90">6,543 jobs</p>
				</div>
				<div
					class="absolute -bottom-4 -right-4 w-20 h-20 rounded-full bg-white opacity-10 group-hover:scale-150 transition-transform duration-500"></div>
			</div>
			<div
				class="bg-gradient-to-r from-amber-400 to-orange-400 p-6 rounded-2xl shadow-lg card-hover cursor-pointer text-white relative overflow-hidden category-card">
				<div class="relative z-10">
					<i
						class="fas fa-users text-3xl mb-4 group-hover:scale-110 transition-transform duration-300"></i>
					<h3 class="text-xl font-semibold mb-2">Human Resources</h3>
					<p class="text-sm opacity-90">4,321 jobs</p>
				</div>
				<div
					class="absolute -bottom-4 -right-4 w-20 h-20 rounded-full bg-white opacity-10 group-hover:scale-150 transition-transform duration-500"></div>
			</div>
		</div>
		<div class="text-center mt-10" >
			<button onclick="opencompany()"
				class="border-2 border-indigo-600 text-indigo-600 px-6 py-3 rounded-xl font-semibold hover:bg-indigo-600 hover:text-white transition flex items-center space-x-2 mx-auto group hover:shadow-lg transform hover:scale-105 transition-all duration-300">
				<span>View All Categories</span> <i
					class="fas fa-arrow-right group-hover:translate-x-1 transition-transform"></i>
			</button>
		</div>
	</section>

	<!-- FEATURED JOBS -->
	<section
		class="py-16 px-6 max-w-7xl mx-auto bg-slate-50 rounded-3xl mb-16">
		<div class="text-center mb-12">
			<h2 class="text-3xl md:text-4xl font-bold text-slate-800 mb-4">Featured
				Jobs</h2>
			<p class="text-slate-600 max-w-2xl mx-auto">Hand-picked
				opportunities from top companies</p>
		</div>
		<div class="grid md:grid-cols-2 lg:grid-cols-3 gap-6">
			<!-- Job Card 1 -->
			<div
				class="p-6 bg-white rounded-2xl shadow-lg job-card border-l-4 border-indigo-500 group">
				<div class="flex justify-between items-start mb-4">
					<div>
						<h3
							class="text-xl font-semibold text-slate-800 group-hover:text-indigo-700 transition-colors">Senior
							Java Developer</h3>
						<p class="text-slate-700 flex items-center mt-1">
							<i class="fas fa-building text-slate-400 mr-2"></i> Infosys ·
							Bangalore
						</p>
					</div>
					<div
						class="w-12 h-12 bg-indigo-100 rounded-lg flex items-center justify-center company-logo">
						<i class="fas fa-laptop-code text-indigo-600 text-xl"></i>
					</div>
				</div>
				<div class="flex flex-wrap gap-2 mb-4">
					<span
						class="bg-indigo-100 text-indigo-700 px-3 py-1 rounded-full text-sm">Java</span>
					<span
						class="bg-indigo-100 text-indigo-700 px-3 py-1 rounded-full text-sm">Spring
						Boot</span> <span
						class="bg-indigo-100 text-indigo-700 px-3 py-1 rounded-full text-sm">Microservices</span>
				</div>
				<div class="flex justify-between items-center mt-4">
					<div>
						<p class="text-slate-600 text-sm">
							<i class="fas fa-briefcase mr-1"></i> 2+ years
						</p>
						<p class="text-emerald-600 font-semibold mt-1">$80,000 -
							$100,000</p>
					</div>
					<button
						class="bg-indigo-600 text-white px-4 py-2 rounded-lg hover:bg-indigo-700 transition text-sm transform hover:scale-105 transition-all duration-300 shadow-md hover:shadow-lg">
						Apply Now</button>
				</div>
			</div>

			<!-- Job Card 2 -->
			<div
				class="p-6 bg-white rounded-2xl shadow-lg job-card border-l-4 border-purple-500 group">
				<div class="flex justify-between items-start mb-4">
					<div>
						<h3
							class="text-xl font-semibold text-slate-800 group-hover:text-purple-700 transition-colors">UX/UI
							Designer</h3>
						<p class="text-slate-700 flex items-center mt-1">
							<i class="fas fa-building text-slate-400 mr-2"></i> Adobe ·
							Remote
						</p>
					</div>
					<div
						class="w-12 h-12 bg-purple-100 rounded-lg flex items-center justify-center company-logo">
						<i class="fas fa-palette text-purple-600 text-xl"></i>
					</div>
				</div>
				<div class="flex flex-wrap gap-2 mb-4">
					<span
						class="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-sm">Figma</span>
					<span
						class="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-sm">UI/UX</span>
					<span
						class="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-sm">Prototyping</span>
				</div>
				<div class="flex justify-between items-center mt-4">
					<div>
						<p class="text-slate-600 text-sm">
							<i class="fas fa-briefcase mr-1"></i> 3+ years
						</p>
						<p class="text-emerald-600 font-semibold mt-1">$75,000 -
							$95,000</p>
					</div>
					<button
						class="bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition text-sm transform hover:scale-105 transition-all duration-300 shadow-md hover:shadow-lg">
						Apply Now</button>
				</div>
			</div>

			<!-- Job Card 3 -->
			<div
				class="p-6 bg-white rounded-2xl shadow-lg job-card border-l-4 border-cyan-500 group">
				<div class="flex justify-between items-start mb-4">
					<div>
						<h3
							class="text-xl font-semibold text-slate-800 group-hover:text-cyan-700 transition-colors">Data
							Scientist</h3>
						<p class="text-slate-700 flex items-center mt-1">
							<i class="fas fa-building text-slate-400 mr-2"></i> Google ·
							Mountain View
						</p>
					</div>
					<div
						class="w-12 h-12 bg-cyan-100 rounded-lg flex items-center justify-center company-logo">
						<i class="fas fa-chart-bar text-cyan-600 text-xl"></i>
					</div>
				</div>
				<div class="flex flex-wrap gap-2 mb-4">
					<span
						class="bg-cyan-100 text-cyan-700 px-3 py-1 rounded-full text-sm">Python</span>
					<span
						class="bg-cyan-100 text-cyan-700 px-3 py-1 rounded-full text-sm">Machine
						Learning</span> <span
						class="bg-cyan-100 text-cyan-700 px-3 py-1 rounded-full text-sm">SQL</span>
				</div>
				<div class="flex justify-between items-center mt-4">
					<div>
						<p class="text-slate-600 text-sm">
							<i class="fas fa-briefcase mr-1"></i> 4+ years
						</p>
						<p class="text-emerald-600 font-semibold mt-1">$120,000 -
							$150,000</p>
					</div>
					<button
						class="bg-cyan-600 text-white px-4 py-2 rounded-lg hover:bg-cyan-700 transition text-sm transform hover:scale-105 transition-all duration-300 shadow-md hover:shadow-lg">
						Apply Now</button>
				</div>
			</div>
		</div>
		<div class="text-center mt-10">
			<button onclick="openJob()"
				class="border-2 border-indigo-600 text-indigo-600 px-6 py-3 rounded-xl font-semibold hover:bg-indigo-600 hover:text-white transition flex items-center space-x-2 mx-auto group hover:shadow-lg transform hover:scale-105 transition-all duration-300">
				<span>View All Jobs</span> <i
					class="fas fa-arrow-right group-hover:translate-x-1 transition-transform"></i>
			</button>
		</div>
	</section>

	<!-- CTA SECTION -->
	<section class="py-16 px-6 max-w-7xl mx-auto mb-16">
		<div
			class="bg-gradient-to-r from-indigo-500 to-purple-500 rounded-3xl p-10 text-white text-center relative overflow-hidden">
			<div class="absolute top-0 left-0 w-full h-full opacity-10">
				<div
					class="absolute top-10 left-10 w-20 h-20 rounded-full bg-white floating-element"></div>
				<div
					class="absolute bottom-20 right-20 w-32 h-32 rounded-full bg-white floating-element"></div>
			</div>
			<div class="relative z-10">
				<h2 class="text-3xl md:text-4xl font-bold mb-4">Ready to find
					your dream job?</h2>
				<p class="text-xl mb-8 max-w-2xl mx-auto">Join thousands of
					professionals who found their perfect career match</p>
				<div class="flex flex-col md:flex-row justify-center gap-4">
					<button
						class="bg-white text-indigo-600 px-8 py-4 rounded-xl font-semibold hover:bg-slate-100 transition flex items-center justify-center space-x-2 shadow-lg hover:shadow-xl transform hover:scale-105 transition-all duration-300">
						<i class="fas fa-user-plus"></i> <span>Create Account</span>
					</button>
					<button
						class="border-2 border-white text-white px-8 py-4 rounded-xl font-semibold hover:bg-white hover:text-indigo-600 transition flex items-center justify-center space-x-2 transform hover:scale-105 transition-all duration-300">
						<i class="fas fa-play-circle"></i> <span>Watch Demo</span>
					</button>
				</div>
			</div>
		</div>
	</section>

	<!-- FOOTER -->
	<footer
		class="bg-gradient-to-r from-indigo-600 to-purple-600 text-white py-12">
		<div class="max-w-7xl mx-auto px-6">
			<div class="grid grid-cols-1 md:grid-cols-4 gap-8">
				<div>
					<div class="flex items-center space-x-2 mb-4">
						<div
							class="w-8 h-8 rounded-full bg-white flex items-center justify-center">
							<i class="fas fa-briefcase text-indigo-600"></i>
						</div>
						<h3 class="text-2xl font-bold">JobPortal</h3>
					</div>
					<p class="text-slate-200">Connecting talent with opportunity
						since 2020.</p>
				</div>
				<div>
					<h4 class="font-semibold text-lg mb-4">For Job Seekers</h4>
					<ul class="space-y-2 text-slate-200">
						<li><a href="#" class="hover:text-white transition-colors">Browse
								Jobs</a></li>
						<li><a href="#" class="hover:text-white transition-colors">Career
								Advice</a></li>
						<li><a href="#" class="hover:text-white transition-colors">Create
								Resume</a></li>
						<li><a href="#" class="hover:text-white transition-colors">Job
								Alerts</a></li>
					</ul>
				</div>
				<div>
					<h4 class="font-semibold text-lg mb-4">For Employers</h4>
					<ul class="space-y-2 text-slate-200">
						<li><a href="#" class="hover:text-white transition-colors">Post
								a Job</a></li>
						<li><a href="#" class="hover:text-white transition-colors">Browse
								Candidates</a></li>
						<li><a href="#" class="hover:text-white transition-colors">Pricing
								Plans</a></li>
						<li><a href="#" class="hover:text-white transition-colors">Employer
								Resources</a></li>
					</ul>
				</div>
				<div>
					<h4 class="font-semibold text-lg mb-4">Contact Us</h4>
					<ul class="space-y-2 text-slate-200">
						<li><i class="fas fa-envelope mr-2"></i>
							contact@jobportal.com</li>
						<li><i class="fas fa-phone mr-2"></i> +1 (555) 123-4567</li>
						<li class="flex space-x-4 mt-4"><a href="#"
							class="text-slate-200 hover:text-white"><i
								class="fab fa-linkedin"></i></a> <a href="#"
							class="text-slate-200 hover:text-white"><i
								class="fab fa-twitter"></i></a> <a href="#"
							class="text-slate-200 hover:text-white"><i
								class="fab fa-facebook"></i></a> <a href="#"
							class="text-slate-200 hover:text-white"><i
								class="fab fa-instagram"></i></a></li>
					</ul>
				</div>
			</div>
			<div
				class="border-t border-slate-400 mt-8 pt-8 text-center text-slate-300">
				<p>&copy; 2023 JobPortal. All rights reserved.</p>
			</div>
		</div>
	</footer>

	<script>
    document.addEventListener('DOMContentLoaded', function() {
      // Show login modal on page load
      setTimeout(() => {
          document.getElementById('loginModal').style.display = 'flex';
      }, 500);
      
      // Search functionality
      const jobSearchInput = document.getElementById('job-search');
      const searchSuggestions = document.getElementById('search-suggestions');
      const searchBtn = document.getElementById('search-btn');
      const advancedSearchToggle = document.getElementById('advanced-search-toggle');
      const advancedSearchPanel = document.getElementById('advanced-search-panel');
      const advancedChevron = document.getElementById('advanced-chevron');
      const filterTags = document.querySelectorAll('.search-filter-tag');
      const popularSearches = document.querySelectorAll('[data-search]');
      
      // Show search suggestions when focusing on search input
      jobSearchInput.addEventListener('focus', function() {
        searchSuggestions.classList.add('active');
      });
      
      // Hide search suggestions when clicking outside
      document.addEventListener('click', function(e) {
        if (!jobSearchInput.contains(e.target) && !searchSuggestions.contains(e.target)) {
          searchSuggestions.classList.remove('active');
        }
      });
      
      // Select suggestion
      const suggestionItems = document.querySelectorAll('.suggestion-item');
      suggestionItems.forEach(item => {
        item.addEventListener('click', function() {
          jobSearchInput.value = this.getAttribute('data-suggestion');
          searchSuggestions.classList.remove('active');
        });
      });
      
      // Toggle advanced search
      advancedSearchToggle.addEventListener('click', function() {
        advancedSearchPanel.classList.toggle('open');
        advancedChevron.classList.toggle('rotate-180');
      });
      
      // Toggle filter tags
      filterTags.forEach(tag => {
        tag.addEventListener('click', function() {
          this.classList.toggle('active');
        });
      });
      
      // Popular searches
      popularSearches.forEach(search => {
        search.addEventListener('click', function() {
          jobSearchInput.value = this.getAttribute('data-search');
        });
      });
      
      // Search button functionality
      searchBtn.addEventListener('click', function() {
        const jobQuery = jobSearchInput.value;
        const locationQuery = document.getElementById('location').value;
        
        if (jobQuery || locationQuery) {
          // In a real application, this would redirect to search results
          alert(`Searching for: ${jobQuery} in ${locationQuery}`);
        } else {
          alert('Please enter a job title or location to search');
        }
      });
      
      // Apply now buttons
      const applyButtons = document.querySelectorAll('button:contains("Apply Now")');
      applyButtons.forEach(button => {
        button.addEventListener('click', function() {
          // In a real application, this would redirect to application page
          alert('Redirecting to application form...');
        });
      });
      
      // Category cards click
      const categoryCards = document.querySelectorAll('.category-card');
      categoryCards.forEach(card => {
        card.addEventListener('click', function() {
          // In a real application, this would redirect to category page
          const categoryName = this.querySelector('h3').textContent;
          alert(`Loading jobs in ${categoryName} category`);
        });
      });
    });

    // Login Modal Functions
    function closeLoginModal() {
        document.getElementById('loginModal').style.display = 'none';
    }

    function togglePassword() {
        const passwordInput = document.getElementById('password');
        const toggleIcon = document.querySelector('.password-toggle i');
        
        if (passwordInput.type === 'password') {
            passwordInput.type = 'text';
            toggleIcon.className = 'fas fa-eye-slash';
        } else {
            passwordInput.type = 'password';
            toggleIcon.className = 'fas fa-eye';
        }
    }

    // Handle login form submission
    document.getElementById('loginForm').addEventListener('submit', function(e) {
        e.preventDefault();
        
        // Get form values
        const email = this.querySelector('input[type="email"]').value;
        const password = this.querySelector('input[type="password"]').value;
        
        // Simple validation
        if (!email || !password) {
            alert('Please fill in all fields');
            return;
        }
        
        // Simulate login process
        const loginBtn = this.querySelector('.login-btn');
        const originalText = loginBtn.innerHTML;
        
        loginBtn.innerHTML = '<i class="fas fa-spinner fa-spin mr-2"></i> Signing In...';
        loginBtn.disabled = true;
        
        // Simulate API call
        setTimeout(() => {
            // In real application, you would validate credentials with backend
            if (email && password) {
                alert('Login successful! Welcome back.');
                closeLoginModal();
            } else {
                alert('Invalid credentials. Please try again.');
            }
            
            loginBtn.innerHTML = originalText;
            loginBtn.disabled = false;
        }, 1500);
    });

    function openJob() {
        window.location.replace("Featured_Jobs.jsp");
    }
    function opencompany() {
        window.location.replace("companies.jsp");
    }
    function singup() {
        window.location.replace("Singup.jsp");
    }
  </script>

</body>
</html>