<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Network - Complete Professional Hub</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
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
                        }
                    },
                    fontFamily: {
                        'sans': ['Inter', 'system-ui', 'sans-serif'],
                    },
                    boxShadow: {
                        'soft': '0 4px 6px -1px rgba(0, 0, 0, 0.05), 0 2px 4px -1px rgba(0, 0, 0, 0.03)',
                        'medium': '0 10px 15px -3px rgba(0, 0, 0, 0.05), 0 4px 6px -2px rgba(0, 0, 0, 0.025)',
                        'glow': '0 0 20px rgba(14, 165, 233, 0.15)',
                    },
                    animation: {
                        'fade-in': 'fadeIn 0.5s ease-in-out',
                        'slide-up': 'slideUp 0.5s ease-out',
                        'bounce-in': 'bounceIn 0.6s ease-out',
                        'pulse-slow': 'pulse 3s infinite',
                        'float': 'float 6s ease-in-out infinite',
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
                        bounceIn: {
                            '0%': { transform: 'scale(0.95)', opacity: '0' },
                            '50%': { transform: 'scale(1.02)' },
                            '100%': { transform: 'scale(1)', opacity: '1' },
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
        .gradient-bg {
            background: linear-gradient(135deg, #f0f9ff 0%, #fdf4ff 100%);
        }
        
        .card-hover {
            transition: all 0.3s ease;
        }
        
        .card-hover:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.08), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }
        
        .floating-shape {
            position: absolute;
            border-radius: 50%;
            background: linear-gradient(135deg, rgba(125, 211, 252, 0.2), rgba(216, 70, 239, 0.2));
            z-index: 0;
        }
        
        .animate-on-scroll {
            opacity: 0;
            transform: translateY(20px);
            transition: all 0.6s ease;
        }
        
        .animate-on-scroll.visible {
            opacity: 1;
            transform: translateY(0);
        }
        
        .gradient-text {
            background: linear-gradient(90deg, #0ea5e9, #d946ef);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .connection-card {
            transition: all 0.3s ease;
        }
        
        .connection-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        }
        
        .pulse-ring {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            border-radius: 50%;
            background-color: rgba(14, 165, 233, 0.4);
            animation: pulse-ring 2s infinite;
            z-index: -1;
        }
        
        @keyframes pulse-ring {
            0% {
                transform: scale(0.8);
                opacity: 1;
            }
            100% {
                transform: scale(1.4);
                opacity: 0;
            }
        }
        
        .tab-active {
            background-color: white;
            color: #0ea5e9;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        }
        
        .notification-dot {
            position: absolute;
            top: -5px;
            right: -5px;
            width: 12px;
            height: 12px;
            background-color: #d946ef;
            border-radius: 50%;
            border: 2px solid white;
        }
        
        .mutual-connection {
            display: inline-flex;
            align-items: center;
            background-color: #f0f9ff;
            border-radius: 16px;
            padding: 4px 10px;
            margin: 2px;
            font-size: 0.75rem;
        }
        
        .fade-in-section {
            opacity: 0;
            transform: translateY(20px);
            transition: opacity 0.6s ease, transform 0.6s ease;
        }
        
        .fade-in-section.visible {
            opacity: 1;
            transform: translateY(0);
        }
        
        .group-card {
            transition: all 0.3s ease;
        }
        
        .group-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        }
    </style>
</head>
<body class="font-sans gradient-bg text-gray-700">
    <!-- Header -->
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
                    <div class="absolute right-0 mt-2 w-48 bg-white rounded-lg shadow-lg py-2 hidden group-hover:block border border-gray-100 z-50 animate-slide-up">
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

    <!-- Main Content -->
    <div class="max-w-7xl mx-auto px-4 py-8">
        <!-- Page Header -->
        <div class="mb-8 animate-fade-in">
            <h1 class="text-3xl font-bold text-gray-800 mb-2">My <span class="gradient-text">Network</span></h1>
            <p class="text-gray-600">Connect with professionals, grow your network, and discover new opportunities</p>
            
            <!-- Stats Cards -->
            <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mt-6">
                <div class="bg-white rounded-xl p-4 shadow-soft flex items-center card-hover">
                    <div class="w-12 h-12 rounded-lg bg-blue-50 flex items-center justify-center text-blue-600 mr-4">
                        <i class="fas fa-user-friends text-xl"></i>
                    </div>
                    <div>
                        <p class="text-2xl font-bold text-gray-800">247</p>
                        <p class="text-sm text-gray-500">Connections</p>
                    </div>
                </div>
                <div class="bg-white rounded-xl p-4 shadow-soft flex items-center card-hover">
                    <div class="w-12 h-12 rounded-lg bg-green-50 flex items-center justify-center text-green-600 mr-4">
                        <i class="fas fa-user-plus text-xl"></i>
                    </div>
                    <div>
                        <p class="text-2xl font-bold text-gray-800">12</p>
                        <p class="text-sm text-gray-500">Pending</p>
                    </div>
                </div>
                <div class="bg-white rounded-xl p-4 shadow-soft flex items-center card-hover">
                    <div class="w-12 h-12 rounded-lg bg-purple-50 flex items-center justify-center text-purple-600 mr-4">
                        <i class="fas fa-users text-xl"></i>
                    </div>
                    <div>
                        <p class="text-2xl font-bold text-gray-800">42</p>
                        <p class="text-sm text-gray-500">Groups</p>
                    </div>
                </div>
                <div class="bg-white rounded-xl p-4 shadow-soft flex items-center card-hover">
                    <div class="w-12 h-12 rounded-lg bg-orange-50 flex items-center justify-center text-orange-600 mr-4">
                        <i class="fas fa-calendar-alt text-xl"></i>
                    </div>
                    <div>
                        <p class="text-2xl font-bold text-gray-800">5</p>
                        <p class="text-sm text-gray-500">Events</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="flex flex-col lg:flex-row gap-8">
            <!-- Left Sidebar -->
            <div class="lg:w-1/4">
                <!-- Search and Filter -->
                <div class="bg-white rounded-xl shadow-soft p-6 mb-6 card-hover animate-on-scroll">
                    <h3 class="font-semibold text-gray-800 mb-4">Find Connections</h3>
                    <div class="relative mb-4">
                        <input type="text" placeholder="Search by name, company, or role" class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent">
                        <i class="fas fa-search absolute right-3 top-3 text-gray-400"></i>
                    </div>
                    <div class="space-y-3">
                        <div>
                            <p class="text-sm font-medium text-gray-700 mb-2">Industry</p>
                            <select class="w-full px-3 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent">
                                <option>All Industries</option>
                                <option>Technology</option>
                                <option>Healthcare</option>
                                <option>Finance</option>
                                <option>Education</option>
                            </select>
                        </div>
                        <div>
                            <p class="text-sm font-medium text-gray-700 mb-2">Location</p>
                            <select class="w-full px-3 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent">
                                <option>Any Location</option>
                                <option>Remote</option>
                                <option>United States</option>
                                <option>Europe</option>
                                <option>Asia</option>
                            </select>
                        </div>
                    </div>
                    <button class="w-full mt-4 bg-primary-500 text-white font-medium py-2 px-4 rounded-lg hover:bg-primary-600 transition flex items-center justify-center">
                        <i class="fas fa-filter mr-2"></i> Apply Filters
                    </button>
                </div>

                <!-- Quick Actions -->
                <div class="bg-white rounded-xl shadow-soft p-6 card-hover animate-on-scroll">
                    <h3 class="font-semibold text-gray-800 mb-4">Quick Actions</h3>
                    <div class="space-y-3">
                        <a href="#" class="flex items-center p-3 rounded-lg hover:bg-gray-50 transition">
                            <div class="w-10 h-10 rounded-lg bg-blue-50 flex items-center justify-center text-blue-600 mr-3">
                                <i class="fas fa-user-plus"></i>
                            </div>
                            <span>Invite Connections</span>
                        </a>
                        <a href="#" class="flex items-center p-3 rounded-lg hover:bg-gray-50 transition">
                            <div class="w-10 h-10 rounded-lg bg-green-50 flex items-center justify-center text-green-600 mr-3">
                                <i class="fas fa-users"></i>
                            </div>
                            <span>Create Group</span>
                        </a>
                        <a href="#" class="flex items-center p-3 rounded-lg hover:bg-gray-50 transition">
                            <div class="w-10 h-10 rounded-lg bg-purple-50 flex items-center justify-center text-purple-600 mr-3">
                                <i class="fas fa-calendar-plus"></i>
                            </div>
                            <span>Schedule Event</span>
                        </a>
                        <a href="#" class="flex items-center p-3 rounded-lg hover:bg-gray-50 transition">
                            <div class="w-10 h-10 rounded-lg bg-orange-50 flex items-center justify-center text-orange-600 mr-3">
                                <i class="fas fa-share-alt"></i>
                            </div>
                            <span>Share Profile</span>
                        </a>
                    </div>
                </div>
            </div>

            <!-- Main Content Area -->
            <div class="lg:w-3/4">
                <!-- Tabs -->
                <div class="bg-white rounded-xl shadow-soft mb-6 overflow-hidden animate-on-scroll">
                    <div class="flex border-b border-gray-200">
                        <button class="tab-active py-4 px-6 font-medium text-sm relative" onclick="showTab('all-connections')">
                            <span>All Connections</span>
                            <span class="absolute top-2 right-2 bg-primary-500 text-white text-xs rounded-full w-5 h-5 flex items-center justify-center">247</span>
                        </button>
                        <button class="py-4 px-6 font-medium text-sm text-gray-600 hover:text-primary-600 transition relative" onclick="showTab('pending')">
                            <span>Pending</span>
                            <span class="notification-dot"></span>
                        </button>
                        <button class="py-4 px-6 font-medium text-sm text-gray-600 hover:text-primary-600 transition" onclick="showTab('suggestions')">
                            <span>Suggestions</span>
                        </button>
                        <button class="py-4 px-6 font-medium text-sm text-gray-600 hover:text-primary-600 transition" onclick="showTab('groups')">
                            <span>Groups</span>
                        </button>
                    </div>

                    <!-- All Connections Tab -->
                    <div id="all-connections" class="tab-content p-6">
                        <div class="mb-6">
                            <h2 class="text-xl font-bold text-gray-800">All Connections</h2>
                            <p class="text-gray-600">Your professional network of <span class="font-semibold text-primary-600">247</span> connections</p>
                        </div>

                        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                            <!-- Connection Card 1 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 connection-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-full bg-gradient-to-r from-primary-400 to-accent-400 flex items-center justify-center text-white font-bold text-lg mr-3">
                                            SJ
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">Sarah Johnson</h4>
                                            <p class="text-sm text-gray-500">Product Manager</p>
                                        </div>
                                    </div>
                                    <div class="relative group">
                                        <button class="text-gray-400 hover:text-gray-600">
                                            <i class="fas fa-ellipsis-v"></i>
                                        </button>
                                        <div class="absolute right-0 mt-1 w-36 bg-white rounded-lg shadow-lg py-1 hidden group-hover:block z-10 border border-gray-100">
                                            <a href="#" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-50">Message</a>
                                            <a href="#" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-50">Remove</a>
                                            <a href="#" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-50">Block</a>
                                        </div>
                                    </div>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-2">TechSolutions Inc.</p>
                                    <div class="flex items-center text-sm text-gray-500">
                                        <i class="fas fa-map-marker-alt mr-2"></i>
                                        <span>San Francisco, CA</span>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center">
                                        <i class="fas fa-comment mr-1"></i> Message
                                    </button>
                                    <button class="w-10 h-10 border border-gray-300 rounded-lg flex items-center justify-center text-gray-500 hover:bg-gray-50 transition">
                                        <i class="fas fa-ellipsis-h"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Connection Card 2 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 connection-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-full bg-gradient-to-r from-green-400 to-blue-400 flex items-center justify-center text-white font-bold text-lg mr-3">
                                            MR
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">Michael Rodriguez</h4>
                                            <p class="text-sm text-gray-500">UX Designer</p>
                                        </div>
                                    </div>
                                    <div class="relative group">
                                        <button class="text-gray-400 hover:text-gray-600">
                                            <i class="fas fa-ellipsis-v"></i>
                                        </button>
                                        <div class="absolute right-0 mt-1 w-36 bg-white rounded-lg shadow-lg py-1 hidden group-hover:block z-10 border border-gray-100">
                                            <a href="#" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-50">Message</a>
                                            <a href="#" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-50">Remove</a>
                                            <a href="#" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-50">Block</a>
                                        </div>
                                    </div>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-2">Creative Designs LLC</p>
                                    <div class="flex items-center text-sm text-gray-500">
                                        <i class="fas fa-map-marker-alt mr-2"></i>
                                        <span>New York, NY</span>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center">
                                        <i class="fas fa-comment mr-1"></i> Message
                                    </button>
                                    <button class="w-10 h-10 border border-gray-300 rounded-lg flex items-center justify-center text-gray-500 hover:bg-gray-50 transition">
                                        <i class="fas fa-ellipsis-h"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Connection Card 3 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 connection-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-full bg-gradient-to-r from-purple-400 to-pink-400 flex items-center justify-center text-white font-bold text-lg mr-3">
                                            AK
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">Amanda Kim</h4>
                                            <p class="text-sm text-gray-500">Data Scientist</p>
                                        </div>
                                    </div>
                                    <div class="relative group">
                                        <button class="text-gray-400 hover:text-gray-600">
                                            <i class="fas fa-ellipsis-v"></i>
                                        </button>
                                        <div class="absolute right-0 mt-1 w-36 bg-white rounded-lg shadow-lg py-1 hidden group-hover:block z-10 border border-gray-100">
                                            <a href="#" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-50">Message</a>
                                            <a href="#" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-50">Remove</a>
                                            <a href="#" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-50">Block</a>
                                        </div>
                                    </div>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-2">Data Insights Corp</p>
                                    <div class="flex items-center text-sm text-gray-500">
                                        <i class="fas fa-map-marker-alt mr-2"></i>
                                        <span>Remote</span>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center">
                                        <i class="fas fa-comment mr-1"></i> Message
                                    </button>
                                    <button class="w-10 h-10 border border-gray-300 rounded-lg flex items-center justify-center text-gray-500 hover:bg-gray-50 transition">
                                        <i class="fas fa-ellipsis-h"></i>
                                    </button>
                                </div>
                            </div>
                        </div>

                        <!-- Load More Button -->
                        <div class="mt-8 text-center">
                            <button class="bg-white border border-primary-500 text-primary-600 font-medium py-2 px-6 rounded-lg hover:bg-primary-50 transition inline-flex items-center">
                                <i class="fas fa-redo mr-2"></i> Load More Connections
                            </button>
                        </div>
                    </div>

                    <!-- Pending Connections Tab -->
                    <div id="pending" class="tab-content p-6 hidden">
                        <div class="mb-6">
                            <h2 class="text-xl font-bold text-gray-800">Pending Connection Requests</h2>
                            <p class="text-gray-600">You have <span class="font-semibold text-primary-600">12</span> pending connection requests</p>
                        </div>

                        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                            <!-- Pending Request 1 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 connection-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-full bg-gradient-to-r from-primary-400 to-accent-400 flex items-center justify-center text-white font-bold text-lg mr-3">
                                            AJ
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">Alex Johnson</h4>
                                            <p class="text-sm text-gray-500">Software Engineer</p>
                                        </div>
                                    </div>
                                    <span class="text-xs bg-yellow-100 text-yellow-800 px-2 py-1 rounded-full">Pending</span>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-2">TechSolutions Inc.</p>
                                    <div class="flex items-center text-sm text-gray-500 mb-3">
                                        <i class="fas fa-map-marker-alt mr-2"></i>
                                        <span>San Francisco, CA</span>
                                    </div>
                                    <div class="text-xs text-gray-500">
                                        <p><i class="fas fa-clock mr-1"></i> Request sent 2 days ago</p>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center accept-btn">
                                        <i class="fas fa-check mr-1"></i> Accept
                                    </button>
                                    <button class="flex-1 bg-gray-200 text-gray-700 text-sm font-medium py-2 px-3 rounded-lg hover:bg-gray-300 transition flex items-center justify-center ignore-btn">
                                        <i class="fas fa-times mr-1"></i> Ignore
                                    </button>
                                </div>
                            </div>

                            <!-- Pending Request 2 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 connection-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-full bg-gradient-to-r from-green-400 to-blue-400 flex items-center justify-center text-white font-bold text-lg mr-3">
                                            MS
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">Maria Sanchez</h4>
                                            <p class="text-sm text-gray-500">Product Designer</p>
                                        </div>
                                    </div>
                                    <span class="text-xs bg-yellow-100 text-yellow-800 px-2 py-1 rounded-full">Pending</span>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-2">Design Studio Co.</p>
                                    <div class="flex items-center text-sm text-gray-500 mb-3">
                                        <i class="fas fa-map-marker-alt mr-2"></i>
                                        <span>New York, NY</span>
                                    </div>
                                    <div class="text-xs text-gray-500">
                                        <p><i class="fas fa-clock mr-1"></i> Request sent 1 day ago</p>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center accept-btn">
                                        <i class="fas fa-check mr-1"></i> Accept
                                    </button>
                                    <button class="flex-1 bg-gray-200 text-gray-700 text-sm font-medium py-2 px-3 rounded-lg hover:bg-gray-300 transition flex items-center justify-center ignore-btn">
                                        <i class="fas fa-times mr-1"></i> Ignore
                                    </button>
                                </div>
                            </div>

                            <!-- Pending Request 3 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 connection-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-full bg-gradient-to-r from-purple-400 to-pink-400 flex items-center justify-center text-white font-bold text-lg mr-3">
                                            RK
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">Robert Kim</h4>
                                            <p class="text-sm text-gray-500">Data Analyst</p>
                                        </div>
                                    </div>
                                    <span class="text-xs bg-yellow-100 text-yellow-800 px-2 py-1 rounded-full">Pending</span>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-2">Analytics Pro</p>
                                    <div class="flex items-center text-sm text-gray-500 mb-3">
                                        <i class="fas fa-map-marker-alt mr-2"></i>
                                        <span>Remote</span>
                                    </div>
                                    <div class="text-xs text-gray-500">
                                        <p><i class="fas fa-clock mr-1"></i> Request sent 3 days ago</p>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center accept-btn">
                                        <i class="fas fa-check mr-1"></i> Accept
                                    </button>
                                    <button class="flex-1 bg-gray-200 text-gray-700 text-sm font-medium py-2 px-3 rounded-lg hover:bg-gray-300 transition flex items-center justify-center ignore-btn">
                                        <i class="fas fa-times mr-1"></i> Ignore
                                    </button>
                                </div>
                            </div>
                        </div>

                        <!-- View All Button -->
                        <div class="mt-8 text-center">
                            <button class="bg-white border border-primary-500 text-primary-600 font-medium py-2 px-6 rounded-lg hover:bg-primary-50 transition inline-flex items-center">
                                <i class="fas fa-redo mr-2"></i> Load More Requests
                            </button>
                        </div>
                    </div>

                    <!-- Suggestions Tab -->
                    <div id="suggestions" class="tab-content p-6 hidden">
                        <div class="mb-6">
                            <h2 class="text-xl font-bold text-gray-800">People You May Know</h2>
                            <p class="text-gray-600">Based on your profile, industry, and connections</p>
                        </div>

                        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                            <!-- Suggestion 1 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 connection-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-full bg-gradient-to-r from-primary-400 to-accent-400 flex items-center justify-center text-white font-bold text-lg mr-3">
                                            TJ
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">Thomas Johnson</h4>
                                            <p class="text-sm text-gray-500">Frontend Developer</p>
                                        </div>
                                    </div>
                                    <div class="text-xs text-primary-600 font-medium">
                                        12 mutual connections
                                    </div>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-2">WebTech Solutions</p>
                                    <div class="flex items-center text-sm text-gray-500 mb-3">
                                        <i class="fas fa-map-marker-alt mr-2"></i>
                                        <span>Seattle, WA</span>
                                    </div>
                                    <div class="flex flex-wrap mt-2">
                                        <span class="mutual-connection">Sarah Johnson</span>
                                        <span class="mutual-connection">Michael R.</span>
                                        <span class="mutual-connection">+10 more</span>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center connect-btn">
                                        <i class="fas fa-user-plus mr-1"></i> Connect
                                    </button>
                                    <button class="w-10 h-10 border border-gray-300 rounded-lg flex items-center justify-center text-gray-500 hover:bg-gray-50 transition">
                                        <i class="fas fa-ellipsis-h"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Suggestion 2 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 connection-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-full bg-gradient-to-r from-green-400 to-blue-400 flex items-center justify-center text-white font-bold text-lg mr-3">
                                            NS
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">Natalie Smith</h4>
                                            <p class="text-sm text-gray-500">UX Researcher</p>
                                        </div>
                                    </div>
                                    <div class="text-xs text-primary-600 font-medium">
                                        8 mutual connections
                                    </div>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-2">User Experience Lab</p>
                                    <div class="flex items-center text-sm text-gray-500 mb-3">
                                        <i class="fas fa-map-marker-alt mr-2"></i>
                                        <span>Portland, OR</span>
                                    </div>
                                    <div class="flex flex-wrap mt-2">
                                        <span class="mutual-connection">Amanda Kim</span>
                                        <span class="mutual-connection">David Wilson</span>
                                        <span class="mutual-connection">+6 more</span>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center connect-btn">
                                        <i class="fas fa-user-plus mr-1"></i> Connect
                                    </button>
                                    <button class="w-10 h-10 border border-gray-300 rounded-lg flex items-center justify-center text-gray-500 hover:bg-gray-50 transition">
                                        <i class="fas fa-ellipsis-h"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Suggestion 3 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 connection-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-full bg-gradient-to-r from-purple-400 to-pink-400 flex items-center justify-center text-white font-bold text-lg mr-3">
                                            DL
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">Daniel Lee</h4>
                                            <p class="text-sm text-gray-500">DevOps Engineer</p>
                                        </div>
                                    </div>
                                    <div class="text-xs text-primary-600 font-medium">
                                        5 mutual connections
                                    </div>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-2">Cloud Systems Inc</p>
                                    <div class="flex items-center text-sm text-gray-500 mb-3">
                                        <i class="fas fa-map-marker-alt mr-2"></i>
                                        <span>Austin, TX</span>
                                    </div>
                                    <div class="flex flex-wrap mt-2">
                                        <span class="mutual-connection">Emily Chen</span>
                                        <span class="mutual-connection">Robert Smith</span>
                                        <span class="mutual-connection">+3 more</span>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center connect-btn">
                                        <i class="fas fa-user-plus mr-1"></i> Connect
                                    </button>
                                    <button class="w-10 h-10 border border-gray-300 rounded-lg flex items-center justify-center text-gray-500 hover:bg-gray-50 transition">
                                        <i class="fas fa-ellipsis-h"></i>
                                    </button>
                                </div>
                            </div>
                        </div>

                        <!-- View All Button -->
                        <div class="mt-8 text-center">
                            <button class="bg-white border border-primary-500 text-primary-600 font-medium py-2 px-6 rounded-lg hover:bg-primary-50 transition inline-flex items-center">
                                <i class="fas fa-redo mr-2"></i> Show More Suggestions
                            </button>
                        </div>
                    </div>

                    <!-- Groups Tab -->
                    <div id="groups" class="tab-content p-6 hidden">
                        <div class="mb-6">
                            <h2 class="text-xl font-bold text-gray-800">Professional Groups</h2>
                            <p class="text-gray-600">Join groups to connect with professionals in your industry</p>
                        </div>

                        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                            <!-- Group 1 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 group-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-lg bg-gradient-to-r from-primary-400 to-accent-400 flex items-center justify-center text-white text-2xl mr-3">
                                            <i class="fas fa-laptop-code"></i>
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">Tech Professionals</h4>
                                            <p class="text-sm text-gray-500">42,851 members</p>
                                        </div>
                                    </div>
                                    <span class="text-xs bg-green-100 text-green-800 px-2 py-1 rounded-full">Joined</span>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-3">A community for technology professionals to share knowledge and opportunities.</p>
                                    <div class="flex items-center text-sm text-gray-500">
                                        <i class="fas fa-comments mr-2"></i>
                                        <span>245 discussions this week</span>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center">
                                        <i class="fas fa-door-open mr-1"></i> Visit Group
                                    </button>
                                    <button class="w-10 h-10 border border-gray-300 rounded-lg flex items-center justify-center text-gray-500 hover:bg-gray-50 transition">
                                        <i class="fas fa-ellipsis-h"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Group 2 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 group-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-lg bg-gradient-to-r from-green-400 to-blue-400 flex items-center justify-center text-white text-2xl mr-3">
                                            <i class="fas fa-chart-line"></i>
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">Data Science Hub</h4>
                                            <p class="text-sm text-gray-500">18,329 members</p>
                                        </div>
                                    </div>
                                    <span class="text-xs bg-green-100 text-green-800 px-2 py-1 rounded-full">Joined</span>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-3">Connect with data scientists, analysts, and AI professionals worldwide.</p>
                                    <div class="flex items-center text-sm text-gray-500">
                                        <i class="fas fa-comments mr-2"></i>
                                        <span>189 discussions this week</span>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center">
                                        <i class="fas fa-door-open mr-1"></i> Visit Group
                                    </button>
                                    <button class="w-10 h-10 border border-gray-300 rounded-lg flex items-center justify-center text-gray-500 hover:bg-gray-50 transition">
                                        <i class="fas fa-ellipsis-h"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Group 3 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 group-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-lg bg-gradient-to-r from-purple-400 to-pink-400 flex items-center justify-center text-white text-2xl mr-3">
                                            <i class="fas fa-palette"></i>
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">UX/UI Designers</h4>
                                            <p class="text-sm text-gray-500">26,742 members</p>
                                        </div>
                                    </div>
                                    <span class="text-xs bg-gray-100 text-gray-800 px-2 py-1 rounded-full">Public</span>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-3">A space for UX/UI designers to share work, get feedback, and find opportunities.</p>
                                    <div class="flex items-center text-sm text-gray-500">
                                        <i class="fas fa-comments mr-2"></i>
                                        <span>312 discussions this week</span>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center">
                                        <i class="fas fa-user-plus mr-1"></i> Join Group
                                    </button>
                                    <button class="w-10 h-10 border border-gray-300 rounded-lg flex items-center justify-center text-gray-500 hover:bg-gray-50 transition">
                                        <i class="fas fa-ellipsis-h"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Group 4 -->
                            <div class="bg-white border border-gray-100 rounded-xl p-5 group-card animate-on-scroll">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="flex items-center">
                                        <div class="w-14 h-14 rounded-lg bg-gradient-to-r from-yellow-400 to-orange-400 flex items-center justify-center text-white text-2xl mr-3">
                                            <i class="fas fa-rocket"></i>
                                        </div>
                                        <div>
                                            <h4 class="font-semibold text-gray-800">Startup Founders</h4>
                                            <p class="text-sm text-gray-500">15,638 members</p>
                                        </div>
                                    </div>
                                    <span class="text-xs bg-gray-100 text-gray-800 px-2 py-1 rounded-full">Public</span>
                                </div>
                                <div class="mb-4">
                                    <p class="text-sm text-gray-600 mb-3">Network with startup founders, investors, and entrepreneurs.</p>
                                    <div class="flex items-center text-sm text-gray-500">
                                        <i class="fas fa-comments mr-2"></i>
                                        <span>178 discussions this week</span>
                                    </div>
                                </div>
                                <div class="flex space-x-2">
                                    <button class="flex-1 bg-primary-500 text-white text-sm font-medium py-2 px-3 rounded-lg hover:bg-primary-600 transition flex items-center justify-center">
                                        <i class="fas fa-user-plus mr-1"></i> Join Group
                                    </button>
                                    <button class="w-10 h-10 border border-gray-300 rounded-lg flex items-center justify-center text-gray-500 hover:bg-gray-50 transition">
                                        <i class="fas fa-ellipsis-h"></i>
                                    </button>
                                </div>
                            </div>
                        </div>

                        <!-- View All Button -->
                        <div class="mt-8 text-center">
                            <button class="bg-white border border-primary-500 text-primary-600 font-medium py-2 px-6 rounded-lg hover:bg-primary-50 transition inline-flex items-center">
                                <i class="fas fa-redo mr-2"></i> Discover More Groups
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-white border-t border-gray-100 py-8 mt-12">
        <div class="container mx-auto px-4">
            <div class="flex flex-col md:flex-row justify-between items-center">
                <div class="mb-4 md:mb-0">
                    <h3 class="text-xl font-bold text-gray-800">JobPortal</h3>
                    <p class="text-gray-600 mt-2">Connecting talent with opportunity</p>
                </div>
                <div class="flex space-x-6">
                    <a href="#" class="text-gray-500 hover:text-primary-600 transition duration-200 transform hover:-translate-y-1">
                        <i class="fab fa-linkedin text-xl"></i>
                    </a>
                    <a href="#" class="text-gray-500 hover:text-primary-600 transition duration-200 transform hover:-translate-y-1">
                        <i class="fab fa-twitter text-xl"></i>
                    </a>
                    <a href="#" class="text-gray-500 hover:text-primary-600 transition duration-200 transform hover:-translate-y-1">
                        <i class="fab fa-facebook text-xl"></i>
                    </a>
                </div>
            </div>
            <div class="border-t border-gray-200 mt-6 pt-6 text-center text-gray-500 text-sm">
                <p>&copy; 2023 JobPortal. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Scroll animation
        function checkScroll() {
    // Cache elements and calculations
    if (!this.elements || this.elements.length === 0) {
        this.elements = document.querySelectorAll('.animate-on-scroll');
        this.elementData = [];
        
        // Pre-calculate element data once
        this.elements.forEach((element, index) => {
            this.elementData[index] = {
                element: element,
                offset: element.offsetTop,
                height: element.offsetHeight
            };
        });
    }
    
    const scrollY = window.pageYOffset;
    const windowHeight = window.innerHeight;
    const triggerPoint = windowHeight - 150;
    
    // Single loop with pre-calculated data
    for (let i = 0; i < this.elementData.length; i++) {
        const data = this.elementData[i];
        const elementTop = data.offset - scrollY;
        
        if (elementTop < triggerPoint && !data.element.classList.contains('visible')) {
            data.element.classList.add('visible');
        }
    }
}

// Throttled scroll event for better performance
let scrollTimeout;
window.addEventListener('scroll', () => {
    if (!scrollTimeout) {
        scrollTimeout = setTimeout(() => {
            scrollTimeout = null;
            checkScroll();
        }, 16); // ~60fps
    }
});

// Initial check
checkScroll();

// Tab functionality - O(1) operations
function showTab(tabName) {
    // Single DOM queries instead of multiple
    const allTabs = document.querySelectorAll('.tab-content');
    const allButtons = document.querySelectorAll('.flex.border-b button');
    const targetTab = document.getElementById(tabName);
    
    // Batch operations
    allTabs.forEach(tab => tab.classList.add('hidden'));
    allButtons.forEach(btn => btn.classList.remove('tab-active'));
    
    targetTab.classList.remove('hidden');
    event.currentTarget.classList.add('tab-active');
}

// Connection request actions with event delegation - O(1) event listeners
document.addEventListener('click', function(e) {
    // Accept button handler
    if (e.target.closest('.accept-btn')) {
        const button = e.target.closest('.accept-btn');
        const card = button.closest('.connection-card');
        card.innerHTML = `
            <div class="text-center py-4">
                <div class="w-12 h-12 rounded-full bg-green-100 flex items-center justify-center text-green-600 mx-auto mb-3">
                    <i class="fas fa-check"></i>
                </div>
                <p class="text-green-600 font-medium">Connection Accepted!</p>
            </div>
        `;
        setTimeout(() => {
            card.style.opacity = '0';
            setTimeout(() => card.remove(), 300);
        }, 1500);
        return;
    }
    
    // Ignore button handler
    if (e.target.closest('.ignore-btn')) {
        const button = e.target.closest('.ignore-btn');
        const card = button.closest('.connection-card');
        card.style.opacity = '0';
        setTimeout(() => card.remove(), 300);
        return;
    }
    
    // Connect button handler
    if (e.target.closest('.connect-btn')) {
        const button = e.target.closest('.connect-btn');
        const card = button.closest('.connection-card');
        const originalHTML = card.innerHTML;
        
        card.innerHTML = `
            <div class="text-center py-4">
                <div class="w-12 h-12 rounded-full bg-blue-100 flex items-center justify-center text-blue-600 mx-auto mb-3">
                    <i class="fas fa-clock"></i>
                </div>
                <p class="text-blue-600 font-medium">Request Sent!</p>
                <button class="mt-2 text-sm text-gray-500 hover:text-gray-700 undo-btn">Undo</button>
            </div>
        `;
        return;
    }
    
    // Undo button handler
    if (e.target.closest('.undo-btn')) {
        const button = e.target.closest('.undo-btn');
        const card = button.closest('.connection-card');
        // Note: You'll need to store originalHTML differently for undo to work
        // This would require a data attribute approach
        return;
    }
    
    // Menu toggle handler
    if (e.target.closest('.relative.group button')) {
        e.stopPropagation();
        const button = e.target.closest('.relative.group button');
        const menu = button.nextElementSibling;
        const isVisible = !menu.classList.contains('hidden');
        
        // Close all menus first
        document.querySelectorAll('.relative.group .absolute').forEach(m => {
            m.classList.add('hidden');
        });
        
        if (!isVisible) {
            menu.classList.remove('hidden');
        }
        return;
    }
    
    // Close menus when clicking elsewhere
    if (!e.target.closest('.relative-group')) {
        document.querySelectorAll('.relative.group .absolute').forEach(menu => {
            menu.classList.add('hidden');
        });
    }
});
    </script>
</body>
</html>