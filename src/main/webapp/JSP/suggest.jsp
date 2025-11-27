<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Who Viewed Your Profile | LinkedIn</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .tab-active {
            border-bottom: 2px solid #0a66c2;
            color: #0a66c2;
            font-weight: 600;
        }
        .profile-view-card {
            transition: all 0.3s ease;
        }
        .online-indicator {
            width: 8px;
            height: 8px;
            background: #10b981;
            border-radius: 50%;
            position: absolute;
            bottom: 2px;
            right: 2px;
            border: 2px solid white;
        }
        .private-viewer {
            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
        }
    </style>
</head>
<body class="bg-gray-50">
    <!-- Navigation -->
    <header class="bg-white shadow-sm sticky top-0 z-50 border-b border-gray-100">
        <div class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
            <a href="index.html" class="flex items-center space-x-2">
                <div class="w-10 h-10 rounded-full bg-blue-50 flex items-center justify-center relative">
                    <div class="pulse-ring"></div>
                    <i class="fas fa-briefcase text-blue-600 text-xl"></i>
                </div>
                <h1 class="text-2xl font-bold text-gray-800">JobPortal</h1>
            </a>
            <nav class="hidden md:flex space-x-6 text-gray-600 text-lg">
                <a href="Home.jsp" class="hover:text-blue-600 transition">Home</a>
                <a href="Featured_Jobs.jsp" class="hover:text-blue-600 transition">Jobs</a>
                <a href="companies.jsp" class="hover:text-blue-600 transition">Companies</a>
                <a href="network.html" class="font-semibold text-blue-600 border-b-2 border-blue-600">Network</a>
                <a href="profileuser.jsp" class="hover:text-blue-600 transition">Profile</a>
                <div class="relative group">
                    <button class="flex items-center space-x-1 hover:text-blue-600">
                        <i class="fas fa-user-circle"></i>
                        <span>John Doe</span>
                        <i class="fas fa-chevron-down text-sm"></i>
                    </button>
                    <div class="absolute right-0 mt-2 w-48 bg-white rounded-lg shadow-lg py-2 hidden group-hover:block border border-gray-100 z-50">
                        <a href="dashboard.html" class="block px-4 py-2 text-gray-700 hover:bg-blue-50 transition"><i class="fas fa-tachometer-alt mr-2"></i>Dashboard</a>
                        <a href="profileuser.jsp" class="block px-4 py-2 text-gray-700 hover:bg-blue-50 transition"><i class="fas fa-user-edit mr-2"></i>Edit Profile</a>
                        <a href="applications.html" class="block px-4 py-2 text-gray-700 hover:bg-blue-50 transition"><i class="fas fa-file-alt mr-2"></i>My Applications</a>
                        <div class="border-t my-1"></div>
                        <a href="index.html" class="block px-4 py-2 text-gray-700 hover:bg-blue-50 transition"><i class="fas fa-sign-out-alt mr-2"></i>Logout</a>
                    </div>
                </div>
            </nav>
            <button class="md:hidden text-gray-600 text-2xl">
                <i class="fas fa-bars"></i>
            </button>
        </div>
    </header>

    <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <!-- Header -->
        <div class="bg-white rounded-lg shadow-sm p-6 mb-6">
            <div class="flex items-center justify-between">
                <div>
                    <h1 class="text-2xl font-bold text-gray-900">Who Viewed Your Profile</h1>
                    <p class="text-gray-600 mt-1">See who's been checking out your profile and how you're appearing in search results</p>
                </div>
                <div class="text-right">
                    <div class="text-3xl font-bold text-gray-900">127</div>
                    <div class="text-green-600 text-sm font-medium flex items-center">
                        <i class="fas fa-arrow-up mr-1"></i>
                        12% increase this week
                    </div>
                </div>
            </div>
        </div>

        <!-- Tabs -->
        <div class="bg-white rounded-lg shadow-sm mb-6">
            <div class="flex border-b">
                <button onclick="showTab('recentViews')" class="px-6 py-4 text-gray-600 hover:text-blue-600 tab-active">
                    Recent Viewers
                </button>
                <button onclick="showTab('allViews')" class="px-6 py-4 text-gray-600 hover:text-blue-600">
                    All Viewers
                </button>
                <button onclick="showTab('privateViewers')" class="px-6 py-4 text-gray-600 hover:text-blue-600">
                    Private Viewers
                </button>
            </div>

            <!-- Recent Viewers Tab -->
            <div id="recentViews" class="tab-content p-6">
                <h3 class="text-lg font-semibold text-gray-900 mb-4">People who viewed your profile in the last 90 days</h3>
                
                <div class="space-y-4">
                    <!-- Viewer 1 -->
                    <div class="profile-view-card bg-white border rounded-lg p-4 flex items-center justify-between hover:shadow-md transition-shadow">
                        <div class="flex items-center space-x-4">
                            <div class="relative">
                                <div class="w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center text-blue-600 font-semibold">
                                    SJ
                                </div>
                                <div class="online-indicator"></div>
                            </div>
                            <div>
                                <div class="font-semibold text-gray-900">Sarah Johnson</div>
                                <div class="text-gray-600 text-sm">Senior Product Manager at TechCorp</div>
                                <div class="text-gray-500 text-xs mt-1 flex items-center space-x-2">
                                    <span class="flex items-center">
                                        <i class="fas fa-eye mr-1 text-blue-500"></i>
                                        Viewed your profile
                                    </span>
                                    <span>•</span>
                                    <span>4 mutual connections</span>
                                    <span>•</span>
                                    <span>2 hours ago</span>
                                </div>
                            </div>
                        </div>
                        <div class="flex space-x-2">
                            <button class="px-4 py-2 bg-blue-600 text-white rounded-full text-sm font-medium hover:bg-blue-700 transition-colors">
                                Connect
                            </button>
                            <button class="px-4 py-2 border border-gray-300 text-gray-700 rounded-full text-sm font-medium hover:bg-gray-50 transition-colors">
                                Message
                            </button>
                        </div>
                    </div>

                    <!-- Viewer 2 -->
                    <div class="profile-view-card bg-white border rounded-lg p-4 flex items-center justify-between hover:shadow-md transition-shadow">
                        <div class="flex items-center space-x-4">
                            <div class="relative">
                                <div class="w-12 h-12 bg-green-100 rounded-full flex items-center justify-center text-green-600 font-semibold">
                                    MC
                                </div>
                            </div>
                            <div>
                                <div class="font-semibold text-gray-900">Mike Chen</div>
                                <div class="text-gray-600 text-sm">Software Engineer at StartupXYZ</div>
                                <div class="text-gray-500 text-xs mt-1 flex items-center space-x-2">
                                    <span class="flex items-center">
                                        <i class="fas fa-eye mr-1 text-blue-500"></i>
                                        Viewed your profile
                                    </span>
                                    <span>•</span>
                                    <span>2 mutual connections</span>
                                    <span>•</span>
                                    <span>5 hours ago</span>
                                </div>
                            </div>
                        </div>
                        <div class="flex space-x-2">
                            <button class="px-4 py-2 bg-blue-600 text-white rounded-full text-sm font-medium hover:bg-blue-700 transition-colors">
                                Connect
                            </button>
                            <button class="px-4 py-2 border border-gray-300 text-gray-700 rounded-full text-sm font-medium hover:bg-gray-50 transition-colors">
                                Message
                            </button>
                        </div>
                    </div>

                    <!-- Viewer 3 -->
                    <div class="profile-view-card bg-white border rounded-lg p-4 flex items-center justify-between hover:shadow-md transition-shadow">
                        <div class="flex items-center space-x-4">
                            <div class="relative">
                                <div class="w-12 h-12 bg-purple-100 rounded-full flex items-center justify-center text-purple-600 font-semibold">
                                    ED
                                </div>
                                <div class="online-indicator"></div>
                            </div>
                            <div>
                                <div class="font-semibold text-gray-900">Emily Davis</div>
                                <div class="text-gray-600 text-sm">Marketing Director at BrandCo</div>
                                <div class="text-gray-500 text-xs mt-1 flex items-center space-x-2">
                                    <span class="flex items-center">
                                        <i class="fas fa-eye mr-1 text-blue-500"></i>
                                        Viewed your profile
                                    </span>
                                    <span>•</span>
                                    <span>7 mutual connections</span>
                                    <span>•</span>
                                    <span>1 day ago</span>
                                </div>
                            </div>
                        </div>
                        <div class="flex space-x-2">
                            <button class="px-4 py-2 bg-blue-600 text-white rounded-full text-sm font-medium hover:bg-blue-700 transition-colors">
                                Connect
                            </button>
                            <button class="px-4 py-2 border border-gray-300 text-gray-700 rounded-full text-sm font-medium hover:bg-gray-50 transition-colors">
                                Message
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- All Viewers Tab -->
            <div id="allViews" class="tab-content p-6 hidden">
                <h3 class="text-lg font-semibold text-gray-900 mb-4">Everyone who has viewed your profile</h3>
                
                <div class="space-y-4">
                    <!-- All Viewer 1 -->
                    <div class="profile-view-card bg-white border rounded-lg p-4 flex items-center justify-between hover:shadow-md transition-shadow">
                        <div class="flex items-center space-x-4">
                            <div class="relative">
                                <div class="w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center text-blue-600 font-semibold">
                                    DW
                                </div>
                            </div>
                            <div>
                                <div class="font-semibold text-gray-900">David Wilson</div>
                                <div class="text-gray-600 text-sm">CEO at InnovateInc</div>
                                <div class="text-gray-500 text-xs mt-1 flex items-center space-x-2">
                                    <span class="flex items-center">
                                        <i class="fas fa-eye mr-1 text-blue-500"></i>
                                        Viewed your profile
                                    </span>
                                    <span>•</span>
                                    <span>12 mutual connections</span>
                                    <span>•</span>
                                    <span>1 week ago</span>
                                </div>
                            </div>
                        </div>
                        <div class="flex space-x-2">
                            <button class="px-4 py-2 bg-blue-600 text-white rounded-full text-sm font-medium hover:bg-blue-700 transition-colors">
                                Connect
                            </button>
                            <button class="px-4 py-2 border border-gray-300 text-gray-700 rounded-full text-sm font-medium hover:bg-gray-50 transition-colors">
                                Message
                            </button>
                        </div>
                    </div>

                    <!-- All Viewer 2 -->
                    <div class="profile-view-card bg-white border rounded-lg p-4 flex items-center justify-between hover:shadow-md transition-shadow">
                        <div class="flex items-center space-x-4">
                            <div class="relative">
                                <div class="w-12 h-12 bg-green-100 rounded-full flex items-center justify-center text-green-600 font-semibold">
                                    LB
                                </div>
                            </div>
                            <div>
                                <div class="font-semibold text-gray-900">Lisa Brown</div>
                                <div class="text-gray-600 text-sm">Recruiter at HireRight</div>
                                <div class="text-gray-500 text-xs mt-1 flex items-center space-x-2">
                                    <span class="flex items-center">
                                        <i class="fas fa-eye mr-1 text-blue-500"></i>
                                        Viewed your profile
                                    </span>
                                    <span>•</span>
                                    <span>8 mutual connections</span>
                                    <span>•</span>
                                    <span>1 week ago</span>
                                </div>
                            </div>
                        </div>
                        <div class="flex space-x-2">
                            <button class="px-4 py-2 bg-blue-600 text-white rounded-full text-sm font-medium hover:bg-blue-700 transition-colors">
                                Connect
                            </button>
                            <button class="px-4 py-2 border border-gray-300 text-gray-700 rounded-full text-sm font-medium hover:bg-gray-50 transition-colors">
                                Message
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Private Viewers Tab -->
            <div id="privateViewers" class="tab-content p-6 hidden">
                <h3 class="text-lg font-semibold text-gray-900 mb-4">Private Profile Viewers</h3>
                <p class="text-gray-600 mb-6">These viewers chose to browse privately. Upgrade to Premium to see who they are.</p>
                
                <div class="space-y-4">
                    <!-- Private Viewer 1 -->
                    <div class="profile-view-card private-viewer border rounded-lg p-4 flex items-center justify-between">
                        <div class="flex items-center space-x-4">
                            <div class="w-12 h-12 bg-gray-300 rounded-full flex items-center justify-center text-gray-600 font-semibold">
                                ?
                            </div>
                            <div>
                                <div class="font-semibold text-gray-900">Private Viewer</div>
                                <div class="text-gray-600 text-sm">Someone from Technology Industry</div>
                                <div class="text-gray-500 text-xs mt-1 flex items-center space-x-2">
                                    <span class="flex items-center">
                                        <i class="fas fa-eye mr-1 text-blue-500"></i>
                                        Viewed your profile privately
                                    </span>
                                    <span>•</span>
                                    <span>3 hours ago</span>
                                </div>
                            </div>
                        </div>
                        <button class="px-4 py-2 bg-purple-600 text-white rounded-full text-sm font-medium hover:bg-purple-700 transition-colors">
                            <i class="fas fa-crown mr-1"></i>
                            See with Premium
                        </button>
                    </div>

                    <!-- Private Viewer 2 -->
                    <div class="profile-view-card private-viewer border rounded-lg p-4 flex items-center justify-between">
                        <div class="flex items-center space-x-4">
                            <div class="w-12 h-12 bg-gray-300 rounded-full flex items-center justify-center text-gray-600 font-semibold">
                                ?
                            </div>
                            <div>
                                <div class="font-semibold text-gray-900">Private Viewer</div>
                                <div class="text-gray-600 text-sm">Someone from Marketing Industry</div>
                                <div class="text-gray-500 text-xs mt-1 flex items-center space-x-2">
                                    <span class="flex items-center">
                                        <i class="fas fa-eye mr-1 text-blue-500"></i>
                                        Viewed your profile privately
                                    </span>
                                    <span>•</span>
                                    <span>1 day ago</span>
                                </div>
                            </div>
                        </div>
                        <button class="px-4 py-2 bg-purple-600 text-white rounded-full text-sm font-medium hover:bg-purple-700 transition-colors">
                            <i class="fas fa-crown mr-1"></i>
                            See with Premium
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Profile Strength & Tips -->
        <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
            <!-- Profile Strength -->
            <div class="bg-white rounded-lg shadow-sm p-6">
                <h3 class="text-lg font-semibold text-gray-900 mb-4">Profile Strength</h3>
                <div class="flex items-center justify-between mb-2">
                    <span class="text-gray-600">Intermediate</span>
                    <span class="text-blue-600 font-medium">75%</span>
                </div>
                <div class="w-full bg-gray-200 rounded-full h-2">
                    <div class="bg-blue-600 h-2 rounded-full" style="width: 75%"></div>
                </div>
                <div class="mt-4 space-y-3">
                    <div class="flex items-center text-green-600 text-sm">
                        <i class="fas fa-check-circle mr-2"></i>
                        <span>Profile photo added</span>
                    </div>
                    <div class="flex items-center text-green-600 text-sm">
                        <i class="fas fa-check-circle mr-2"></i>
                        <span>Experience section complete</span>
                    </div>
                    <div class="flex items-center text-green-600 text-sm">
                        <i class="fas fa-check-circle mr-2"></i>
                        <span>Education added</span>
                    </div>
                    <div class="flex items-center text-gray-400 text-sm">
                        <i class="fas fa-exclamation-circle mr-2"></i>
                        <span>Add 5 more skills</span>
                    </div>
                    <div class="flex items-center text-gray-400 text-sm">
                        <i class="fas fa-exclamation-circle mr-2"></i>
                        <span>Get 3 more recommendations</span>
                    </div>
                </div>
            </div>

            <!-- Tips to Get More Views -->
            <div class="bg-white rounded-lg shadow-sm p-6">
                <h3 class="text-lg font-semibold text-gray-900 mb-4">Get More Profile Views</h3>
                <div class="space-y-4">
                    <div class="flex items-start space-x-3">
                        <i class="fas fa-edit text-blue-600 mt-1"></i>
                        <div>
                            <div class="font-medium text-gray-900">Share an update</div>
                            <div class="text-gray-600 text-sm">Post about your recent work or achievements</div>
                        </div>
                    </div>
                    <div class="flex items-start space-x-3">
                        <i class="fas fa-comment text-blue-600 mt-1"></i>
                        <div>
                            <div class="font-medium text-gray-900">Engage with your network</div>
                            <div class="text-gray-600 text-sm">Comment on posts from your connections</div>
                        </div>
                    </div>
                    <div class="flex items-start space-x-3">
                        <i class="fas fa-search text-blue-600 mt-1"></i>
                        <div>
                            <div class="font-medium text-gray-900">Optimize your headline</div>
                            <div class="text-gray-600 text-sm">Use keywords recruiters search for</div>
                        </div>
                    </div>
                    <div class="flex items-start space-x-3">
                        <i class="fas fa-users text-blue-600 mt-1"></i>
                        <div>
                            <div class="font-medium text-gray-900">Join relevant groups</div>
                            <div class="text-gray-600 text-sm">Participate in industry discussions</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Simple tab functionality
        function showTab(tabName) {
            // Hide all tab contents
            document.querySelectorAll('.tab-content').forEach(tab => {
                tab.classList.add('hidden');
            });
            
            // Remove active class from all tabs
            document.querySelectorAll('.flex.border-b button').forEach(tab => {
                tab.classList.remove('tab-active');
            });
            
            // Show selected tab and add active class
            document.getElementById(tabName).classList.remove('hidden');
            event.currentTarget.classList.add('tab-active');
        }
    </script>
</body>
</html>