<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>John Doe's Profile | JobPortal</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .profile-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .skill-tag {
            transition: all 0.3s ease;
        }
        .skill-tag:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .connection-btn {
            transition: all 0.3s ease;
        }
    </style>
</head>
<body class="bg-gray-50">
    <!-- Public Navigation -->
    <header class="bg-white shadow-sm sticky top-0 z-50 border-b border-gray-100">
        <div class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
            <a href="index.html" class="flex items-center space-x-2">
                <div class="w-10 h-10 rounded-full bg-blue-50 flex items-center justify-center">
                    <i class="fas fa-briefcase text-blue-600 text-xl"></i>
                </div>
                <h1 class="text-2xl font-bold text-gray-800">JobPortal</h1>
            </a>
            <nav class="hidden md:flex space-x-6 text-gray-600 text-lg">
                <a href="Home.jsp" class="hover:text-blue-600 transition">Home</a>
                <a href="Featured_Jobs.jsp" class="hover:text-blue-600 transition">Jobs</a>
                <a href="companies.jsp" class="hover:text-blue-600 transition">Companies</a>
                <a href="network.html" class="hover:text-blue-600 transition">Network</a>
                <a href="login.html" class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition">
                    Sign In
                </a>
            </nav>
            <button class="md:hidden text-gray-600 text-2xl">
                <i class="fas fa-bars"></i>
            </button>
        </div>
    </header>

    <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <!-- Public Profile Header -->
        <div class="bg-white rounded-lg shadow-sm overflow-hidden mb-6">
            <div class="profile-header h-48 relative">
                <div class="absolute bottom-4 left-6 flex items-end space-x-4">
                    <div class="w-32 h-32 bg-white rounded-full border-4 border-white shadow-lg flex items-center justify-center">
                        <img src="https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400&h=400&fit=crop&crop=face" 
                             alt="John Doe" class="w-full h-full rounded-full object-cover">
                    </div>
                    <div class="mb-4 text-white">
                        <h1 class="text-3xl font-bold">John Doe</h1>
                        <p class="text-lg opacity-90">Senior Software Engineer at TechCorp</p>
                        <p class="text-sm opacity-80 flex items-center mt-1">
                            <i class="fas fa-map-marker-alt mr-2"></i>
                            San Francisco, California, United States
                        </p>
                        <p class="text-sm opacity-80 flex items-center mt-1">
                            <i class="fas fa-users mr-2"></i>
                            127 connections
                        </p>
                    </div>
                </div>
                <div class="absolute top-4 right-4 flex space-x-3">
                    <button class="connection-btn bg-white text-blue-600 px-6 py-2 rounded-lg shadow-sm hover:shadow-md transition-shadow font-medium border border-blue-600 hover:bg-blue-50">
                        <i class="fas fa-user-plus mr-2"></i>Connect
                    </button>
                    <button class="connection-btn bg-blue-600 text-white px-6 py-2 rounded-lg shadow-sm hover:shadow-md transition-shadow font-medium hover:bg-blue-700">
                        <i class="fas fa-envelope mr-2"></i>Message
                    </button>
                </div>
            </div>
            
            <!-- Public Profile Stats -->
            <div class="px-6 py-4 border-b bg-gray-50">
                <div class="flex space-x-8 text-center">
                    <div>
                        <div class="text-2xl font-bold text-gray-900">8+</div>
                        <div class="text-gray-600 text-sm">Years Experience</div>
                    </div>
                    <div>
                        <div class="text-2xl font-bold text-gray-900">15+</div>
                        <div class="text-gray-600 text-sm">Projects Completed</div>
                    </div>
                    <div>
                        <div class="text-2xl font-bold text-gray-900">5</div>
                        <div class="text-gray-600 text-sm">Languages</div>
                    </div>
                    <div>
                        <div class="text-2xl font-bold text-gray-900">12</div>
                        <div class="text-gray-600 text-sm">Skills</div>
                    </div>
                </div>
            </div>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
            <!-- Left Column -->
            <div class="lg:col-span-2 space-y-6">
                <!-- About Section -->
                <div class="bg-white rounded-lg shadow-sm p-6">
                    <h2 class="text-xl font-bold text-gray-900 mb-4">About</h2>
                    <p class="text-gray-700 leading-relaxed">
                        Passionate software engineer with 8+ years of experience in building scalable web applications. 
                        Specialized in Java, Spring Boot, and cloud technologies. Love solving complex problems and 
                        mentoring junior developers. Always eager to learn new technologies and contribute to open-source projects.
                    </p>
                    <div class="mt-4 flex flex-wrap gap-2">
                        <span class="px-3 py-1 bg-blue-100 text-blue-700 rounded-full text-sm">Full-Stack Development</span>
                        <span class="px-3 py-1 bg-green-100 text-green-700 rounded-full text-sm">Cloud Architecture</span>
                        <span class="px-3 py-1 bg-purple-100 text-purple-700 rounded-full text-sm">Team Leadership</span>
                        <span class="px-3 py-1 bg-yellow-100 text-yellow-700 rounded-full text-sm">Problem Solving</span>
                    </div>
                </div>

                <!-- Experience Section -->
                <div class="bg-white rounded-lg shadow-sm p-6">
                    <h2 class="text-xl font-bold text-gray-900 mb-6">Experience</h2>
                    
                    <div class="space-y-6">
                        <!-- Experience 1 -->
                        <div class="flex space-x-4">
                            <div class="w-12 h-12 bg-blue-100 rounded-lg flex items-center justify-center">
                                <i class="fas fa-building text-blue-600 text-xl"></i>
                            </div>
                            <div class="flex-1">
                                <h3 class="font-semibold text-gray-900">Senior Software Engineer</h3>
                                <p class="text-gray-700">TechCorp · Full-time</p>
                                <p class="text-gray-500 text-sm">Jun 2020 - Present · 3 yrs 8 mos</p>
                                <p class="text-gray-600 mt-2">
                                    Lead development of microservices architecture. Improved system performance by 40% 
                                    through optimization and implemented CI/CD pipelines. Manage a team of 4 developers.
                                </p>
                                <div class="flex flex-wrap gap-2 mt-3">
                                    <span class="px-3 py-1 bg-blue-100 text-blue-700 rounded-full text-sm">Java</span>
                                    <span class="px-3 py-1 bg-blue-100 text-blue-700 rounded-full text-sm">Spring Boot</span>
                                    <span class="px-3 py-1 bg-blue-100 text-blue-700 rounded-full text-sm">AWS</span>
                                    <span class="px-3 py-1 bg-blue-100 text-blue-700 rounded-full text-sm">Docker</span>
                                    <span class="px-3 py-1 bg-blue-100 text-blue-700 rounded-full text-sm">Kubernetes</span>
                                </div>
                            </div>
                        </div>

                        <!-- Experience 2 -->
                        <div class="flex space-x-4">
                            <div class="w-12 h-12 bg-green-100 rounded-lg flex items-center justify-center">
                                <i class="fas fa-code text-green-600 text-xl"></i>
                            </div>
                            <div class="flex-1">
                                <h3 class="font-semibold text-gray-900">Software Engineer</h3>
                                <p class="text-gray-700">StartupXYZ · Full-time</p>
                                <p class="text-gray-500 text-sm">Mar 2017 - May 2020 · 3 yrs 3 mos</p>
                                <p class="text-gray-600 mt-2">
                                    Developed full-stack web applications using React and Node.js. 
                                    Collaborated with product team to deliver features on tight deadlines.
                                    Built RESTful APIs and implemented real-time features.
                                </p>
                                <div class="flex flex-wrap gap-2 mt-3">
                                    <span class="px-3 py-1 bg-green-100 text-green-700 rounded-full text-sm">React</span>
                                    <span class="px-3 py-1 bg-green-100 text-green-700 rounded-full text-sm">Node.js</span>
                                    <span class="px-3 py-1 bg-green-100 text-green-700 rounded-full text-sm">MongoDB</span>
                                    <span class="px-3 py-1 bg-green-100 text-green-700 rounded-full text-sm">JavaScript</span>
                                    <span class="px-3 py-1 bg-green-100 text-green-700 rounded-full text-sm">Express.js</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Education Section -->
                <div class="bg-white rounded-lg shadow-sm p-6">
                    <h2 class="text-xl font-bold text-gray-900 mb-6">Education</h2>
                    
                    <div class="flex space-x-4">
                        <div class="w-12 h-12 bg-purple-100 rounded-lg flex items-center justify-center">
                            <i class="fas fa-graduation-cap text-purple-600 text-xl"></i>
                        </div>
                        <div class="flex-1">
                            <h3 class="font-semibold text-gray-900">Stanford University</h3>
                            <p class="text-gray-700">Master of Science in Computer Science</p>
                            <p class="text-gray-500 text-sm">2015 - 2017</p>
                            <p class="text-gray-600 mt-2">
                                GPA: 3.8/4.0. Specialized in Artificial Intelligence and Machine Learning. 
                                Thesis on "Neural Networks for Image Recognition". Coursework included Advanced Algorithms, 
                                Distributed Systems, and Cloud Computing.
                            </p>
                        </div>
                    </div>
                </div>

                <!-- Skills & Expertise -->
                <div class="bg-white rounded-lg shadow-sm p-6">
                    <h2 class="text-xl font-bold text-gray-900 mb-6">Skills & Expertise</h2>
                    
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        <div class="skill-tag p-4 border rounded-lg hover:border-blue-300 cursor-pointer">
                            <div class="flex justify-between items-start">
                                <span class="font-semibold text-gray-900">Java</span>
                                <span class="text-blue-600 text-sm font-medium">Expert</span>
                            </div>
                            <div class="w-full bg-gray-200 rounded-full h-2 mt-2">
                                <div class="bg-blue-600 h-2 rounded-full" style="width: 95%"></div>
                            </div>
                        </div>
                        
                        <div class="skill-tag p-4 border rounded-lg hover:border-blue-300 cursor-pointer">
                            <div class="flex justify-between items-start">
                                <span class="font-semibold text-gray-900">Spring Boot</span>
                                <span class="text-blue-600 text-sm font-medium">Expert</span>
                            </div>
                            <div class="w-full bg-gray-200 rounded-full h-2 mt-2">
                                <div class="bg-blue-600 h-2 rounded-full" style="width: 90%"></div>
                            </div>
                        </div>
                        
                        <div class="skill-tag p-4 border rounded-lg hover:border-blue-300 cursor-pointer">
                            <div class="flex justify-between items-start">
                                <span class="font-semibold text-gray-900">AWS</span>
                                <span class="text-blue-600 text-sm font-medium">Advanced</span>
                            </div>
                            <div class="w-full bg-gray-200 rounded-full h-2 mt-2">
                                <div class="bg-blue-600 h-2 rounded-full" style="width: 85%"></div>
                            </div>
                        </div>
                        
                        <div class="skill-tag p-4 border rounded-lg hover:border-blue-300 cursor-pointer">
                            <div class="flex justify-between items-start">
                                <span class="font-semibold text-gray-900">React</span>
                                <span class="text-blue-600 text-sm font-medium">Advanced</span>
                            </div>
                            <div class="w-full bg-gray-200 rounded-full h-2 mt-2">
                                <div class="bg-blue-600 h-2 rounded-full" style="width: 80%"></div>
                            </div>
                        </div>

                        <div class="skill-tag p-4 border rounded-lg hover:border-blue-300 cursor-pointer">
                            <div class="flex justify-between items-start">
                                <span class="font-semibold text-gray-900">Docker</span>
                                <span class="text-blue-600 text-sm font-medium">Advanced</span>
                            </div>
                            <div class="w-full bg-gray-200 rounded-full h-2 mt-2">
                                <div class="bg-blue-600 h-2 rounded-full" style="width: 75%"></div>
                            </div>
                        </div>

                        <div class="skill-tag p-4 border rounded-lg hover:border-blue-300 cursor-pointer">
                            <div class="flex justify-between items-start">
                                <span class="font-semibold text-gray-900">SQL</span>
                                <span class="text-blue-600 text-sm font-medium">Advanced</span>
                            </div>
                            <div class="w-full bg-gray-200 rounded-full h-2 mt-2">
                                <div class="bg-blue-600 h-2 rounded-full" style="width: 85%"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Column -->
            <div class="space-y-6">
                <!-- Contact & Connect -->
                <div class="bg-white rounded-lg shadow-sm p-6">
                    <h2 class="text-xl font-bold text-gray-900 mb-4">Connect with John</h2>
                    <div class="space-y-3">
                        <button class="w-full connection-btn bg-blue-600 text-white py-3 rounded-lg hover:bg-blue-700 transition font-medium">
                            <i class="fas fa-user-plus mr-2"></i>Connect
                        </button>
                        <button class="w-full connection-btn border border-blue-600 text-blue-600 py-3 rounded-lg hover:bg-blue-50 transition font-medium">
                            <i class="fas fa-envelope mr-2"></i>Send Message
                        </button>
                        <button class="w-full connection-btn border border-gray-300 text-gray-700 py-3 rounded-lg hover:bg-gray-50 transition font-medium">
                            <i class="fas fa-share-alt mr-2"></i>Share Profile
                        </button>
                    </div>
                    
                    <div class="mt-6 pt-6 border-t">
                        <h3 class="font-semibold text-gray-900 mb-3">Professional Links</h3>
                        <div class="space-y-2">
                            <a href="#" class="flex items-center space-x-3 text-gray-700 hover:text-blue-600 transition">
                                <i class="fab fa-linkedin text-blue-600 w-5"></i>
                                <span>LinkedIn Profile</span>
                            </a>
                            <a href="#" class="flex items-center space-x-3 text-gray-700 hover:text-blue-600 transition">
                                <i class="fab fa-github text-gray-700 w-5"></i>
                                <span>GitHub Portfolio</span>
                            </a>
                            <a href="#" class="flex items-center space-x-3 text-gray-700 hover:text-blue-600 transition">
                                <i class="fas fa-globe text-green-600 w-5"></i>
                                <span>Personal Website</span>
                            </a>
                        </div>
                    </div>
                </div>

                <!-- Achievements & Certifications -->
                <div class="bg-white rounded-lg shadow-sm p-6">
                    <h2 class="text-xl font-bold text-gray-900 mb-4">Achievements</h2>
                    <div class="grid grid-cols-2 gap-4 text-center">
                        <div class="p-3 bg-yellow-50 rounded-lg">
                            <i class="fas fa-trophy text-yellow-600 text-2xl mb-2"></i>
                            <div class="text-sm font-medium text-gray-900">Top Performer</div>
                            <div class="text-xs text-gray-600">TechCorp 2022</div>
                        </div>
                        <div class="p-3 bg-blue-50 rounded-lg">
                            <i class="fas fa-code text-blue-600 text-2xl mb-2"></i>
                            <div class="text-sm font-medium text-gray-900">Open Source</div>
                            <div class="text-xs text-gray-600">15+ Projects</div>
                        </div>
                        <div class="p-3 bg-green-50 rounded-lg">
                            <i class="fas fa-certificate text-green-600 text-2xl mb-2"></i>
                            <div class="text-sm font-medium text-gray-900">AWS Certified</div>
                            <div class="text-xs text-gray-600">Solutions Architect</div>
                        </div>
                        <div class="p-3 bg-purple-50 rounded-lg">
                            <i class="fas fa-users text-purple-600 text-2xl mb-2"></i>
                            <div class="text-sm font-medium text-gray-900">Mentor</div>
                            <div class="text-xs text-gray-600">5+ Mentees</div>
                        </div>
                    </div>
                </div>

                <!-- Languages -->
                <div class="bg-white rounded-lg shadow-sm p-6">
                    <h2 class="text-xl font-bold text-gray-900 mb-4">Languages</h2>
                    <div class="space-y-3">
                        <div>
                            <div class="flex justify-between mb-1">
                                <span class="text-gray-700">English</span>
                                <span class="text-gray-500 text-sm">Native</span>
                            </div>
                            <div class="w-full bg-gray-200 rounded-full h-2">
                                <div class="bg-green-600 h-2 rounded-full" style="width: 100%"></div>
                            </div>
                        </div>
                        <div>
                            <div class="flex justify-between mb-1">
                                <span class="text-gray-700">Spanish</span>
                                <span class="text-gray-500 text-sm">Professional</span>
                            </div>
                            <div class="w-full bg-gray-200 rounded-full h-2">
                                <div class="bg-blue-600 h-2 rounded-full" style="width: 80%"></div>
                            </div>
                        </div>
                        <div>
                            <div class="flex justify-between mb-1">
                                <span class="text-gray-700">French</span>
                                <span class="text-gray-500 text-sm">Intermediate</span>
                            </div>
                            <div class="w-full bg-gray-200 rounded-full h-2">
                                <div class="bg-yellow-600 h-2 rounded-full" style="width: 60%"></div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Similar Profiles -->
                <div class="bg-white rounded-lg shadow-sm p-6">
                    <h2 class="text-xl font-bold text-gray-900 mb-4">Similar Professionals</h2>
                    <div class="space-y-4">
                        <div class="flex items-center space-x-3">
                            <img src="https://images.unsplash.com/photo-1494790108755-2616b612b786?w=40&h=40&fit=crop&crop=face" 
                                 alt="Sarah Chen" class="w-10 h-10 rounded-full">
                            <div class="flex-1">
                                <p class="font-medium text-gray-900">Sarah Chen</p>
                                <p class="text-gray-600 text-sm">Lead Developer at DataTech</p>
                            </div>
                            <button class="text-blue-600 hover:text-blue-700">
                                <i class="fas fa-user-plus"></i>
                            </button>
                        </div>
                        <div class="flex items-center space-x-3">
                            <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=40&h=40&fit=crop&crop=face" 
                                 alt="Mike Rodriguez" class="w-10 h-10 rounded-full">
                            <div class="flex-1">
                                <p class="font-medium text-gray-900">Mike Rodriguez</p>
                                <p class="text-gray-600 text-sm">Cloud Architect at CloudSystems</p>
                            </div>
                            <button class="text-blue-600 hover:text-blue-700">
                                <i class="fas fa-user-plus"></i>
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Public Footer -->
    <footer class="bg-gray-800 text-white py-8 mt-12">
        <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="grid grid-cols-1 md:grid-cols-4 gap-8">
                <div>
                    <h3 class="text-lg font-bold mb-4">JobPortal</h3>
                    <p class="text-gray-400 text-sm">
                        Connecting talent with opportunity. Find your dream job or your next great hire.
                    </p>
                </div>
                <div>
                    <h4 class="font-semibold mb-4">For Job Seekers</h4>
                    <ul class="space-y-2 text-sm text-gray-400">
                        <li><a href="#" class="hover:text-white transition">Browse Jobs</a></li>
                        <li><a href="#" class="hover:text-white transition">Career Advice</a></li>
                        <li><a href="#" class="hover:text-white transition">Resume Builder</a></li>
                    </ul>
                </div>
                <div>
                    <h4 class="font-semibold mb-4">For Employers</h4>
                    <ul class="space-y-2 text-sm text-gray-400">
                        <li><a href="#" class="hover:text-white transition">Post a Job</a></li>
                        <li><a href="#" class="hover:text-white transition">Browse Candidates</a></li>
                        <li><a href="#" class="hover:text-white transition">Pricing</a></li>
                    </ul>
                </div>
                <div>
                    <h4 class="font-semibold mb-4">Connect</h4>
                    <div class="flex space-x-4">
                        <a href="#" class="text-gray-400 hover:text-white transition">
                            <i class="fab fa-linkedin text-lg"></i>
                        </a>
                        <a href="#" class="text-gray-400 hover:text-white transition">
                            <i class="fab fa-twitter text-lg"></i>
                        </a>
                        <a href="#" class="text-gray-400 hover:text-white transition">
                            <i class="fab fa-facebook text-lg"></i>
                        </a>
                    </div>
                </div>
            </div>
            <div class="border-t border-gray-700 mt-8 pt-8 text-center text-sm text-gray-400">
                <p>&copy; 2024 JobPortal. All rights reserved.</p>
            </div>
        </div>
    </footer>
</body>
</html>