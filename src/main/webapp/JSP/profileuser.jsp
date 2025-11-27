<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>My Profile - JobPortal</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <style>
    .hero-gradient {
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
    }
    .btn-gradient {
      background: linear-gradient(90deg, #ff7e5f, #feb47b);
    }
    .card-hover {
      transition: all 0.3s ease;
    }
    .card-hover:hover {
      transform: translateY(-2px);
    }
    .tab-active {
      border-bottom: 3px solid #7c3aed;
      color: #7c3aed;
      font-weight: 600;
    }
    .skill-tag {
      transition: all 0.2s ease;
    }
    .skill-tag:hover {
      transform: scale(1.05);
    }
  </style>
</head>
<body class="bg-gray-50 text-gray-800 font-sans">

	<!-- NAVBAR -->
		<header
		class="bg-white shadow-sm sticky top-0 z-50 border-b border-gray-100">
		<div
			class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
			<a href="Home.jsp" class="flex items-center space-x-2">
				<div
					class="w-10 h-10 rounded-full bg-blue-50 flex items-center justify-center relative">
					<div class="pulse-ring"></div>
					<i class="fas fa-briefcase text-blue-600 text-xl"></i>
				</div>
				<h1 class="text-2xl font-bold text-gray-800">JobPortal</h1>
			</a>
			<nav class="hidden md:flex space-x-6 text-gray-600 text-lg">
				<a href="Home.jsp" class="hover:text-blue-600 transition">Home</a> <a
					href="Featured_Jobs.jsp" class="hover:text-blue-600 transition">Jobs</a>
				<a href="companies.jsp"
					class="hover:text-blue-600 transition">Companies</a>
				<a href="profileuser.jsp" class="font-semibold text-blue-600 border-b-2 border-blue-600">Profile</a>
				<div class="relative group">
					<button class="flex items-center space-x-1 hover:text-blue-600">
						<i class="fas fa-user-circle"></i> <span>John Doe</span> <i
							class="fas fa-chevron-down text-sm"></i>
					</button>
					<div
						class="absolute right-0 mt-2 w-48 bg-white rounded-lg shadow-lg py-2 hidden group-hover:block border border-gray-100 z-50 animate-slide-up">
						<a href="dashboard.html"
							class="block px-4 py-2 text-gray-700 hover:bg-blue-50 transition"><i
							class="fas fa-tachometer-alt mr-2"></i>Dashboard</a> <a
							href="profileuser.jsp"
							class="block px-4 py-2 text-gray-700 hover:bg-blue-50 transition"><i
							class="fas fa-user-edit mr-2"></i>Edit Profile</a> <a
							href="applications.html"
							class="block px-4 py-2 text-gray-700 hover:bg-blue-50 transition"><i
							class="fas fa-file-alt mr-2"></i>My Applications</a>
						<div class="border-t my-1"></div>
						<a href="index.html"
							class="block px-4 py-2 text-gray-700 hover:bg-blue-50 transition"><i
							class="fas fa-sign-out-alt mr-2"></i>Logout</a>
					</div>
				</div>
			</nav>
			<button class="md:hidden text-gray-600 text-2xl">
				<i class="fas fa-bars"></i>
			</button>
		</div>
	</header>

  <!-- PROFILE HEADER -->
  <section class="bg-white border-b">
    <div class="max-w-6xl mx-auto px-6 py-8">
      <div class="flex flex-col md:flex-row items-start md:items-center gap-6">
        <!-- Profile Picture -->
        <div class="relative">
          <div class="w-32 h-32 rounded-full bg-gradient-to-r from-purple-400 to-blue-500 flex items-center justify-center text-white text-4xl font-bold">
            JD
          </div>
          <button class="absolute bottom-0 right-0 bg-white rounded-full p-2 shadow-lg border hover:bg-gray-50 transition">
            <i class="fas fa-camera text-purple-600"></i>
          </button>
        </div>
        
        <!-- Profile Info -->
        <div class="flex-1">
          <div class="flex flex-col md:flex-row md:items-center justify-between gap-4">
            <div>
              <h1 class="text-3xl font-bold text-gray-800">John Doe</h1>
              <p class="text-xl text-gray-600 mt-1">Senior Software Engineer</p>
              <div class="flex items-center mt-2 text-gray-500">
                <i class="fas fa-map-marker-alt mr-2"></i>
                <span>San Francisco, CA</span>
                <span class="mx-2">•</span>
                <i class="fas fa-envelope mr-2"></i>
                <span>john.doe@example.com</span>
              </div>
            </div>
            <div class="flex gap-3">
              <button class="bg-purple-600 text-white px-6 py-2 rounded-lg hover:bg-purple-700 transition font-semibold flex items-center gap-2">
                <i class="fas fa-download"></i>
                <span>Download CV</span>
              </button>
              <button class="border border-purple-600 text-purple-600 px-6 py-2 rounded-lg hover:bg-purple-50 transition font-semibold flex items-center gap-2">
                <i class="fas fa-edit"></i>
                <span>Edit Profile</span>
              </button>
            </div>
          </div>
          
          <!-- Profile Stats -->
          <div class="flex gap-6 mt-6">
            <div class="text-center">
              <div class="text-2xl font-bold text-purple-600">12</div>
              <div class="text-gray-500 text-sm">Applications</div>
            </div>
            <div class="text-center">
              <div class="text-2xl font-bold text-green-600">3</div>
              <div class="text-gray-500 text-sm">Interviews</div>
            </div>
            <div class="text-center">
              <div class="text-2xl font-bold text-blue-600">85%</div>
              <div class="text-gray-500 text-sm">Profile Complete</div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- MAIN CONTENT -->
  <main class="max-w-6xl mx-auto px-6 py-8">
    <div class="flex flex-col lg:flex-row gap-8">
      
      <!-- LEFT SIDEBAR -->
      <div class="lg:w-1/4">
        <!-- Navigation Tabs -->
        <div class="bg-white rounded-xl shadow-sm p-6 mb-6">
          <h3 class="font-semibold text-gray-700 mb-4">Profile Sections</h3>
          <nav class="space-y-2">
            <a href="#personal" class="block py-2 px-4 rounded-lg tab-active">Personal Information</a>
            <a href="#experience" class="block py-2 px-4 rounded-lg hover:bg-purple-50 text-gray-600">Work Experience</a>
            <a href="#education" class="block py-2 px-4 rounded-lg hover:bg-purple-50 text-gray-600">Education</a>
            <a href="#skills" class="block py-2 px-4 rounded-lg hover:bg-purple-50 text-gray-600">Skills</a>
            <a href="#projects" class="block py-2 px-4 rounded-lg hover:bg-purple-50 text-gray-600">Projects</a>
            <a href="#preferences" class="block py-2 px-4 rounded-lg hover:bg-purple-50 text-gray-600">Job Preferences</a>
          </nav>
        </div>
        
        <!-- Profile Completion -->
        <div class="bg-white rounded-xl shadow-sm p-6">
          <h3 class="font-semibold text-gray-700 mb-4">Profile Strength</h3>
          <div class="w-full bg-gray-200 rounded-full h-2 mb-2">
            <div class="bg-green-500 h-2 rounded-full" style="width: 85%"></div>
          </div>
          <p class="text-sm text-gray-600 mb-4">Your profile is 85% complete. Add more details to increase your visibility.</p>
          <ul class="space-y-2 text-sm text-gray-600">
            <li class="flex items-center">
              <i class="fas fa-check text-green-500 mr-2"></i>
              <span>Basic Information</span>
            </li>
            <li class="flex items-center">
              <i class="fas fa-check text-green-500 mr-2"></i>
              <span>Work Experience</span>
            </li>
            <li class="flex items-center">
              <i class="fas fa-check text-green-500 mr-2"></i>
              <span>Education</span>
            </li>
            <li class="flex items-center">
              <i class="fas fa-times text-red-500 mr-2"></i>
              <span>Skills & Certifications</span>
            </li>
            <li class="flex items-center">
              <i class="fas fa-times text-red-500 mr-2"></i>
              <span>Projects Portfolio</span>
            </li>
          </ul>
        </div>
      </div>
      
      <!-- RIGHT CONTENT -->
      <div class="lg:w-3/4">
        
        <!-- Personal Information Section -->
        <section id="personal" class="bg-white rounded-xl shadow-sm p-6 mb-6">
          <div class="flex justify-between items-center mb-6">
            <h2 class="text-2xl font-bold text-gray-800">Personal Information</h2>
            <button class="text-purple-600 hover:text-purple-800 transition">
              <i class="fas fa-edit"></i>
            </button>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Full Name</label>
              <p class="text-gray-900">John Doe</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Email Address</label>
              <p class="text-gray-900">john.doe@example.com</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Phone Number</label>
              <p class="text-gray-900">+1 (555) 123-4567</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Location</label>
              <p class="text-gray-900">San Francisco, California, USA</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Date of Birth</label>
              <p class="text-gray-900">March 15, 1990</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">LinkedIn</label>
              <a href="#" class="text-purple-600 hover:text-purple-800">linkedin.com/in/johndoe</a>
            </div>
          </div>
          
          <div class="mt-6">
            <label class="block text-sm font-medium text-gray-700 mb-2">Professional Summary</label>
            <p class="text-gray-700">
              Senior Software Engineer with 8+ years of experience in full-stack development. 
              Specialized in JavaScript, React, Node.js, and cloud technologies. 
              Passionate about building scalable applications and mentoring junior developers.
            </p>
          </div>
        </section>
        
        <!-- Work Experience Section -->
        <section id="experience" class="bg-white rounded-xl shadow-sm p-6 mb-6">
          <div class="flex justify-between items-center mb-6">
            <h2 class="text-2xl font-bold text-gray-800">Work Experience</h2>
            <button class="bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition flex items-center gap-2">
              <i class="fas fa-plus"></i>
              <span>Add Experience</span>
            </button>
          </div>
          
          <div class="space-y-6">
            <!-- Experience 1 -->
            <div class="border-l-4 border-purple-500 pl-6 py-2">
              <div class="flex justify-between items-start">
                <div>
                  <h3 class="text-xl font-semibold text-gray-800">Senior Software Engineer</h3>
                  <p class="text-gray-600">TechCorp Inc.</p>
                </div>
                <span class="bg-green-100 text-green-800 px-3 py-1 rounded-full text-sm">Current</span>
              </div>
              <p class="text-gray-500 text-sm mt-1">Jan 2020 - Present • San Francisco, CA</p>
              <p class="text-gray-700 mt-3">
                Lead development of customer-facing web applications using React and Node.js. 
                Manage a team of 5 developers and collaborate with product managers to deliver features.
              </p>
              <div class="flex flex-wrap gap-2 mt-3">
                <span class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm">React</span>
                <span class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm">Node.js</span>
                <span class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm">AWS</span>
                <span class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm">MongoDB</span>
              </div>
            </div>
            
            <!-- Experience 2 -->
            <div class="border-l-4 border-blue-500 pl-6 py-2">
              <div class="flex justify-between items-start">
                <div>
                  <h3 class="text-xl font-semibold text-gray-800">Software Engineer</h3>
                  <p class="text-gray-600">StartUpXYZ</p>
                </div>
              </div>
              <p class="text-gray-500 text-sm mt-1">Jun 2016 - Dec 2019 • Austin, TX</p>
              <p class="text-gray-700 mt-3">
                Developed and maintained multiple web applications using Angular and Python. 
                Implemented CI/CD pipelines and improved application performance by 40%.
              </p>
              <div class="flex flex-wrap gap-2 mt-3">
                <span class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm">Angular</span>
                <span class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm">Python</span>
                <span class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm">Django</span>
                <span class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm">Docker</span>
              </div>
            </div>
          </div>
        </section>
        
        <!-- Education Section -->
        <section id="education" class="bg-white rounded-xl shadow-sm p-6 mb-6">
          <div class="flex justify-between items-center mb-6">
            <h2 class="text-2xl font-bold text-gray-800">Education</h2>
            <button class="bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition flex items-center gap-2">
              <i class="fas fa-plus"></i>
              <span>Add Education</span>
            </button>
          </div>
          
          <div class="space-y-6">
            <!-- Education 1 -->
            <div class="border-l-4 border-green-500 pl-6 py-2">
              <h3 class="text-xl font-semibold text-gray-800">Master of Science in Computer Science</h3>
              <p class="text-gray-600">Stanford University</p>
              <p class="text-gray-500 text-sm mt-1">2014 - 2016 • Stanford, CA</p>
              <p class="text-gray-700 mt-2">GPA: 3.8/4.0</p>
            </div>
            
            <!-- Education 2 -->
            <div class="border-l-4 border-yellow-500 pl-6 py-2">
              <h3 class="text-xl font-semibold text-gray-800">Bachelor of Science in Software Engineering</h3>
              <p class="text-gray-600">University of Texas at Austin</p>
              <p class="text-gray-500 text-sm mt-1">2010 - 2014 • Austin, TX</p>
              <p class="text-gray-700 mt-2">GPA: 3.6/4.0</p>
            </div>
          </div>
        </section>
        
        <!-- Skills Section -->
        <section id="skills" class="bg-white rounded-xl shadow-sm p-6 mb-6">
          <div class="flex justify-between items-center mb-6">
            <h2 class="text-2xl font-bold text-gray-800">Skills & Expertise</h2>
            <button class="bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition flex items-center gap-2">
              <i class="fas fa-plus"></i>
              <span>Add Skills</span>
            </button>
          </div>
          
          <div class="mb-6">
            <h3 class="text-lg font-semibold text-gray-700 mb-3">Technical Skills</h3>
            <div class="flex flex-wrap gap-3">
              <div class="bg-purple-100 text-purple-800 px-4 py-2 rounded-lg skill-tag flex items-center gap-2">
                <span>JavaScript</span>
                <button class="text-purple-600 hover:text-purple-800">
                  <i class="fas fa-times"></i>
                </button>
              </div>
              <div class="bg-blue-100 text-blue-800 px-4 py-2 rounded-lg skill-tag flex items-center gap-2">
                <span>React</span>
                <button class="text-blue-600 hover:text-blue-800">
                  <i class="fas fa-times"></i>
                </button>
              </div>
              <div class="bg-green-100 text-green-800 px-4 py-2 rounded-lg skill-tag flex items-center gap-2">
                <span>Node.js</span>
                <button class="text-green-600 hover:text-green-800">
                  <i class="fas fa-times"></i>
                </button>
              </div>
              <div class="bg-yellow-100 text-yellow-800 px-4 py-2 rounded-lg skill-tag flex items-center gap-2">
                <span>Python</span>
                <button class="text-yellow-600 hover:text-yellow-800">
                  <i class="fas fa-times"></i>
                </button>
              </div>
              <div class="bg-red-100 text-red-800 px-4 py-2 rounded-lg skill-tag flex items-center gap-2">
                <span>AWS</span>
                <button class="text-red-600 hover:text-red-800">
                  <i class="fas fa-times"></i>
                </button>
              </div>
              <div class="bg-indigo-100 text-indigo-800 px-4 py-2 rounded-lg skill-tag flex items-center gap-2">
                <span>MongoDB</span>
                <button class="text-indigo-600 hover:text-indigo-800">
                  <i class="fas fa-times"></i>
                </button>
              </div>
            </div>
          </div>
          
          <div>
            <h3 class="text-lg font-semibold text-gray-700 mb-3">Soft Skills</h3>
            <div class="flex flex-wrap gap-3">
              <div class="bg-gray-100 text-gray-800 px-4 py-2 rounded-lg skill-tag">Team Leadership</div>
              <div class="bg-gray-100 text-gray-800 px-4 py-2 rounded-lg skill-tag">Problem Solving</div>
              <div class="bg-gray-100 text-gray-800 px-4 py-2 rounded-lg skill-tag">Communication</div>
              <div class="bg-gray-100 text-gray-800 px-4 py-2 rounded-lg skill-tag">Project Management</div>
            </div>
          </div>
        </section>
        
        <!-- Job Preferences Section -->
        <section id="preferences" class="bg-white rounded-xl shadow-sm p-6">
          <div class="flex justify-between items-center mb-6">
            <h2 class="text-2xl font-bold text-gray-800">Job Preferences</h2>
            <button class="text-purple-600 hover:text-purple-800 transition">
              <i class="fas fa-edit"></i>
            </button>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Desired Job Title</label>
              <p class="text-gray-900">Senior Software Engineer / Tech Lead</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Employment Type</label>
              <p class="text-gray-900">Full-time</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Work Arrangement</label>
              <p class="text-gray-900">Hybrid (3 days office / 2 days remote)</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Preferred Locations</label>
              <p class="text-gray-900">San Francisco, Seattle, Austin, Remote</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Expected Salary</label>
              <p class="text-gray-900">$130,000 - $160,000</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Notice Period</label>
              <p class="text-gray-900">30 days</p>
            </div>
          </div>
          
          <div class="mt-6">
            <label class="block text-sm font-medium text-gray-700 mb-2">Industries of Interest</label>
            <div class="flex flex-wrap gap-2">
              <span class="bg-purple-100 text-purple-800 px-3 py-1 rounded-full text-sm">Technology</span>
              <span class="bg-purple-100 text-purple-800 px-3 py-1 rounded-full text-sm">FinTech</span>
              <span class="bg-purple-100 text-purple-800 px-3 py-1 rounded-full text-sm">Healthcare IT</span>
              <span class="bg-purple-100 text-purple-800 px-3 py-1 rounded-full text-sm">E-commerce</span>
            </div>
          </div>
        </section>
      </div>
    </div>
  </main>

  <!-- FOOTER -->
  <footer class="bg-gradient-to-r from-purple-700 via-indigo-600 to-blue-500 text-white py-12 mt-12">
    <div class="max-w-7xl mx-auto px-6">
      <div class="grid grid-cols-1 md:grid-cols-4 gap-8">
        <div>
          <div class="flex items-center space-x-2 mb-4">
            <div class="w-8 h-8 rounded-full bg-white flex items-center justify-center">
              <i class="fas fa-briefcase text-purple-700"></i>
            </div>
            <h3 class="text-2xl font-bold">JobPortal</h3>
          </div>
          <p class="text-gray-200">Connecting talent with opportunity since 2020.</p>
          <div class="flex space-x-4 mt-4">
            <a href="#" class="w-10 h-10 rounded-full bg-white bg-opacity-10 flex items-center justify-center hover:bg-opacity-20 transition">
              <i class="fab fa-facebook-f"></i>
            </a>
            <a href="#" class="w-10 h-10 rounded-full bg-white bg-opacity-10 flex items-center justify-center hover:bg-opacity-20 transition">
              <i class="fab fa-twitter"></i>
            </a>
            <a href="#" class="w-10 h-10 rounded-full bg-white bg-opacity-10 flex items-center justify-center hover:bg-opacity-20 transition">
              <i class="fab fa-linkedin-in"></i>
            </a>
            <a href="#" class="w-10 h-10 rounded-full bg-white bg-opacity-10 flex items-center justify-center hover:bg-opacity-20 transition">
              <i class="fab fa-instagram"></i>
            </a>
          </div>
        </div>
        <div>
          <h4 class="text-lg font-semibold mb-4">For Job Seekers</h4>
          <ul class="space-y-2 text-gray-200">
            <li><a href="jobs.html" class="hover:text-white transition">Browse Jobs</a></li>
            <li><a href="#" class="hover:text-white transition">Career Advice</a></li>
            <li><a href="#" class="hover:text-white transition">Resume Builder</a></li>
            <li><a href="#" class="hover:text-white transition">Job Alerts</a></li>
          </ul>
        </div>
        <div>
          <h4 class="text-lg font-semibold mb-4">For Employers</h4>
          <ul class="space-y-2 text-gray-200">
            <li><a href="#" class="hover:text-white transition">Post a Job</a></li>
            <li><a href="#" class="hover:text-white transition">Browse Candidates</a></li>
            <li><a href="#" class="hover:text-white transition">Pricing Plans</a></li>
            <li><a href="#" class="hover:text-white transition">Employer Resources</a></li>
          </ul>
        </div>
        <div>
          <h4 class="text-lg font-semibold mb-4">Company</h4>
          <ul class="space-y-2 text-gray-200">
            <li><a href="about.html" class="hover:text-white transition">About Us</a></li>
            <li><a href="#" class="hover:text-white transition">Careers</a></li>
            <li><a href="#" class="hover:text-white transition">Contact Us</a></li>
            <li><a href="#" class="hover:text-white transition">Blog</a></li>
          </ul>
        </div>
      </div>
      <div class="border-t border-gray-400 mt-8 pt-8 text-center text-gray-300">
        <p>© 2025 JobPortal. All rights reserved. | <a href="#" class="hover:text-white transition">Privacy Policy</a> | <a href="#" class="hover:text-white transition">Terms of Service</a></p>
      </div>
    </div>
  </footer>

  <script>
    // Tab navigation
    document.querySelectorAll('nav a').forEach(tab => {
      tab.addEventListener('click', function(e) {
        e.preventDefault();
        
        // Remove active class from all tabs
        document.querySelectorAll('nav a').forEach(t => {
          t.classList.remove('tab-active');
          t.classList.add('text-gray-600', 'hover:bg-purple-50');
        });
        
        // Add active class to clicked tab
        this.classList.add('tab-active');
        this.classList.remove('text-gray-600', 'hover:bg-purple-50');
        
        // Scroll to section
        const targetId = this.getAttribute('href');
        document.querySelector(targetId).scrollIntoView({
          behavior: 'smooth'
        });
      });
    });
    
    // Skill removal
    document.querySelectorAll('.skill-tag button').forEach(button => {
      button.addEventListener('click', function() {
        this.parentElement.remove();
      });
    });
    
    // Add experience/education/skills buttons
    document.querySelectorAll('button:has(.fa-plus)').forEach(button => {
      button.addEventListener('click', function() {
        const section = this.closest('section').id;
        alert(`Add new ${section} form would open here!`);
      });
    });
  </script>

</body>
</html>