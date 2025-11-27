<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="dao.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Company Registration Portal</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap');
        
        body {
            font-family: 'Inter', sans-serif;
        }
        
        .gradient-bg {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .card-hover {
            transition: all 0.3s ease;
        }
        
        .card-hover:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }
        
        .input-focus {
            transition: all 0.3s ease;
        }
        
        .input-focus:focus {
            transform: scale(1.02);
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
    </style>
</head>
<body class="gradient-bg min-h-screen">
    <!-- Navigation Bar -->
    <nav class="bg-white/90 backdrop-blur-md shadow-lg sticky top-0 z-50">
        <div class="max-w-7xl mx-auto px-4">
            <div class="flex justify-between items-center h-16">
                <!-- Logo -->
                <div class="flex items-center space-x-3">
                    <div class="w-10 h-10 bg-gradient-to-r from-blue-600 to-purple-700 rounded-xl flex items-center justify-center shadow-lg">
                        <i class="fas fa-building text-white text-lg"></i>
                    </div>
                    <div>
                        <span class="text-xl font-bold text-gray-800">CompanyHub</span>
                        <span class="text-xs text-purple-600 font-medium bg-purple-100 px-2 py-1 rounded-full ml-2">PRO</span>
                    </div>
                </div>

                <!-- Desktop Menu -->
                <div class="hidden md:flex items-center space-x-8">
                    <a href="#" class="text-purple-600 font-semibold border-b-2 border-purple-600 pb-1 transition-all duration-200">
                        <i class="fas fa-home mr-2"></i>Home
                    </a>
                    <a href="#" class="text-gray-600 hover:text-purple-600 transition-all duration-200 font-medium flex items-center">
                        <i class="fas fa-building mr-2"></i>Companies
                    </a>
                    <a href="#" class="text-gray-600 hover:text-purple-600 transition-all duration-200 font-medium flex items-center">
                        <i class="fas fa-briefcase mr-2"></i>Jobs
                    </a>
                    <a href="#" class="text-gray-600 hover:text-purple-600 transition-all duration-200 font-medium flex items-center">
                        <i class="fas fa-info-circle mr-2"></i>About
                    </a>
                </div>

                <!-- User Actions -->
                <div class="flex items-center space-x-4">
                    <button class="bg-gradient-to-r from-blue-500 to-purple-600 hover:from-blue-600 hover:to-purple-700 text-white px-6 py-2 rounded-xl transition-all duration-200 font-semibold shadow-lg hover:shadow-xl transform hover:-translate-y-0.5 flex items-center">
                        <i class="fas fa-rocket mr-2"></i>Get Started
                    </button>
                    <button class="text-gray-600 hover:text-purple-600 transition-all duration-200 font-semibold border-2 border-gray-300 hover:border-purple-400 px-4 py-2 rounded-xl flex items-center">
                        <i class="fas fa-sign-in-alt mr-2"></i>Login
                    </button>
                </div>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container mx-auto px-4 py-8">
        <!-- Progress Indicator -->
        <div class="max-w-4xl mx-auto mb-8">
            <div class="bg-white/20 backdrop-blur-sm rounded-2xl p-6 shadow-lg">
                <div class="flex items-center justify-between mb-4">
                    <h2 class="text-white text-xl font-bold">Company Registration Progress</h2>
                    <span class="text-white/80 text-sm">Step 1 of 3</span>
                </div>
                <div class="w-full bg-white/30 rounded-full h-2">
                    <div class="bg-white h-2 rounded-full" style="width: 33%"></div>
                </div>
                <div class="flex justify-between mt-4">
                    <div class="w-8 h-8 bg-white/30 rounded-full flex items-center justify-center text-white font-bold text-sm">1</div>
                    <div class="w-8 h-8 bg-white/20 rounded-full flex items-center justify-center text-white/60 font-bold text-sm">2</div>
                    <div class="w-8 h-8 bg-white/20 rounded-full flex items-center justify-center text-white/60 font-bold text-sm">3</div>
                </div>
            </div>
        </div>

        <div class="max-w-4xl mx-auto">
            <div class="bg-white rounded-3xl shadow-2xl overflow-hidden card-hover">
                <!-- Header -->
                <div class="relative bg-gradient-to-r from-blue-600 to-purple-700 text-white p-8 lg:p-12">
                    <div class="absolute top-4 right-4">
                        <span class="bg-white/20 backdrop-blur-sm px-3 py-1 rounded-full text-sm font-medium">New Registration</span>
                    </div>
                    
                    <div class="flex flex-col lg:flex-row items-center justify-between">
                        <div class="text-center lg:text-left mb-6 lg:mb-0">
                            <div class="flex items-center justify-center lg:justify-start mb-4">
                                <div class="w-16 h-16 bg-white/20 rounded-2xl flex items-center justify-center mr-4 backdrop-blur-sm">
                                    <i class="fas fa-building text-2xl"></i>
                                </div>
                                <div>
                                    <h1 class="text-3xl lg:text-4xl font-bold">Register Your Company</h1>
                                    <p class="text-blue-100 text-lg mt-2">Join 10,000+ companies already on our platform</p>
                                </div>
                            </div>
                        </div>
                        
                        <div class="bg-white/10 backdrop-blur-sm rounded-2xl p-4 lg:p-6">
                            <div class="flex items-center space-x-4">
                                <div class="text-center">
                                    <div class="text-2xl font-bold">24h</div>
                                    <div class="text-blue-100 text-sm">Approval Time</div>
                                </div>
                                <div class="h-8 w-px bg-white/30"></div>
                                <div class="text-center">
                                    <div class="text-2xl font-bold">99%</div>
                                    <div class="text-blue-100 text-sm">Success Rate</div>
                                </div>
                                <div class="h-8 w-px bg-white/30"></div>
                                <div class="text-center">
                                    <div class="text-2xl font-bold">10K+</div>
                                    <div class="text-blue-100 text-sm">Companies</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Display any error messages from previous submission -->
                <% 
                String errorMessage = (String) request.getAttribute("errorMessage");
                String successMessage = (String) request.getAttribute("successMessage");
                if (errorMessage != null) { 
                %>
                <div class="bg-red-500 text-white p-4 m-6 rounded-2xl flex items-center shadow-lg">
                    <div class="w-12 h-12 bg-white/20 rounded-full flex items-center justify-center mr-4">
                        <i class="fas fa-exclamation-triangle text-xl"></i>
                    </div>
                    <div>
                        <strong class="text-lg">Registration Error</strong>
                        <div class="text-sm opacity-90"><%= errorMessage %></div>
                    </div>
                </div>
                <% } %>
                
                <% if (successMessage != null) { %>
                <div class="bg-green-500 text-white p-4 m-6 rounded-2xl flex items-center shadow-lg">
                    <div class="w-12 h-12 bg-white/20 rounded-full flex items-center justify-center mr-4">
                        <i class="fas fa-check text-xl"></i>
                    </div>
                    <div>
                        <strong class="text-lg">Registration Successful!</strong>
                        <div class="text-sm opacity-90"><%= successMessage %></div>
                    </div>
                </div>
                <% } %>

                <!-- Form -->
                <form action="Company_save.jsp" method="post" id="companyRegistrationForm" class="p-8 lg:p-12 space-y-8">
                    <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">
                        <!-- Left Column -->
                        <div class="space-y-8">
                            <!-- Company Name -->
                            <div class="group">
                                <label class="block text-gray-700 font-semibold mb-3 text-lg">Company Name</label>
                                <div class="relative">
                                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                        <i class="fas fa-building text-gray-400"></i>
                                    </div>
                                    <input type="text" id="companyName" name="companyName"
                                        class="input-focus w-full pl-12 pr-4 py-4 border-2 border-gray-200 rounded-2xl focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-all duration-200 bg-gray-50/50"
                                        placeholder="Enter your company name" required
                                        value="<%= request.getParameter("companyName") != null ? request.getParameter("companyName") : "" %>">
                                </div>
                            </div>

                            <!-- Website URL -->
                            <div class="group">
                                <label class="block text-gray-700 font-semibold mb-3 text-lg">Website URL</label>
                                <div class="relative">
                                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                        <i class="fas fa-globe text-gray-400"></i>
                                    </div>
                                    <input type="url" id="websiteUrl" name="websiteUrl"
                                        class="input-focus w-full pl-12 pr-4 py-4 border-2 border-gray-200 rounded-2xl focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-all duration-200 bg-gray-50/50"
                                        placeholder="https://yourcompany.com" required
                                        value="<%= request.getParameter("websiteUrl") != null ? request.getParameter("websiteUrl") : "" %>">
                                </div>
                            </div>

                            <!-- Industry -->
                            <div class="group">
                                <label class="block text-gray-700 font-semibold mb-3 text-lg">Industry</label>
                                <div class="relative">
                                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                        <i class="fas fa-industry text-gray-400"></i>
                                    </div>
                                    <select id="industry" name="industry"
                                        class="input-focus w-full pl-12 pr-10 py-4 border-2 border-gray-200 rounded-2xl focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-all duration-200 bg-gray-50/50 appearance-none" required>
                                        <option value="">Select Industry</option>
                                        <option value="Technology" <%= "Technology".equals(request.getParameter("industry")) ? "selected" : "" %>>🚀 Technology</option>
                                        <option value="Healthcare" <%= "Healthcare".equals(request.getParameter("industry")) ? "selected" : "" %>>🏥 Healthcare</option>
                                        <option value="Finance" <%= "Finance".equals(request.getParameter("industry")) ? "selected" : "" %>>💼 Finance</option>
                                        <option value="Education" <%= "Education".equals(request.getParameter("industry")) ? "selected" : "" %>>🎓 Education</option>
                                        <option value="Manufacturing" <%= "Manufacturing".equals(request.getParameter("industry")) ? "selected" : "" %>>🏭 Manufacturing</option>
                                        <option value="Retail" <%= "Retail".equals(request.getParameter("industry")) ? "selected" : "" %>>🛍️ Retail</option>
                                        <option value="Other" <%= "Other".equals(request.getParameter("industry")) ? "selected" : "" %>>🔷 Other</option>
                                    </select>
                                    <div class="absolute inset-y-0 right-0 pr-4 flex items-center pointer-events-none">
                                        <i class="fas fa-chevron-down text-gray-400"></i>
                                    </div>
                                </div>
                            </div>

                            <!-- Employee Count -->
                            <div class="group">
                                <label class="block text-gray-700 font-semibold mb-3 text-lg">Team Size</label>
                                <div class="relative">
                                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                        <i class="fas fa-users text-gray-400"></i>
                                    </div>
                                    <select id="employeeCount" name="employeeCount"
                                        class="input-focus w-full pl-12 pr-10 py-4 border-2 border-gray-200 rounded-2xl focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-all duration-200 bg-gray-50/50 appearance-none" required>
                                        <option value="">Select Team Size</option>
                                        <option value="1-10" <%= "1-10".equals(request.getParameter("employeeCount")) ? "selected" : "" %>>👥 1-10 employees</option>
                                        <option value="11-50" <%= "11-50".equals(request.getParameter("employeeCount")) ? "selected" : "" %>>👥👥 11-50 employees</option>
                                        <option value="51-200" <%= "51-200".equals(request.getParameter("employeeCount")) ? "selected" : "" %>>🏢 51-200 employees</option>
                                        <option value="201-500" <%= "201-500".equals(request.getParameter("employeeCount")) ? "selected" : "" %>>🏢🏢 201-500 employees</option>
                                        <option value="501-1000" <%= "501-1000".equals(request.getParameter("employeeCount")) ? "selected" : "" %>>🏛️ 501-1000 employees</option>
                                        <option value="1001-5000" <%= "1001-5000".equals(request.getParameter("employeeCount")) ? "selected" : "" %>>🏛️🏛️ 1001-5000 employees</option>
                                        <option value="5000+" <%= "5000+".equals(request.getParameter("employeeCount")) ? "selected" : "" %>>🌍 5000+ employees</option>
                                    </select>
                                    <div class="absolute inset-y-0 right-0 pr-4 flex items-center pointer-events-none">
                                        <i class="fas fa-chevron-down text-gray-400"></i>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Right Column -->
                        <div class="space-y-8">
                            <!-- Company Logo URL -->
                            <div class="group">
                                <label class="block text-gray-700 font-semibold mb-3 text-lg">Company Logo URL</label>
                                <div class="relative">
                                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                        <i class="fas fa-image text-gray-400"></i>
                                    </div>
                                    <input type="url" id="companyLogoUrl" name="companyLogoUrl"
                                        class="input-focus w-full pl-12 pr-4 py-4 border-2 border-gray-200 rounded-2xl focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-all duration-200 bg-gray-50/50"
                                        placeholder="https://example.com/logo.png"
                                        value="<%= request.getParameter("companyLogoUrl") != null ? request.getParameter("companyLogoUrl") : "" %>">
                                </div>
                                <p class="text-gray-500 text-sm mt-2">Optional - Add your company logo for better branding</p>
                            </div>

                            <!-- Founded Year -->
                            <div class="group">
                                <label class="block text-gray-700 font-semibold mb-3 text-lg">Founded Year</label>
                                <div class="relative">
                                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                        <i class="fas fa-calendar text-gray-400"></i>
                                    </div>
                                    <input type="number" id="foundedYear" name="foundedYear" min="1900" max="2024"
                                        class="input-focus w-full pl-12 pr-4 py-4 border-2 border-gray-200 rounded-2xl focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-all duration-200 bg-gray-50/50"
                                        placeholder="Enter founding year" required
                                        value="<%= request.getParameter("foundedYear") != null ? request.getParameter("foundedYear") : "" %>">
                                </div>
                            </div>

                            <!-- Headquarters -->
                            <div class="grid grid-cols-1 gap-4">
                                <!-- Headquarters City -->
                                <div class="group">
                                    <label class="block text-gray-700 font-semibold mb-3 text-lg">Headquarters City</label>
                                    <div class="relative">
                                        <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                            <i class="fas fa-city text-gray-400"></i>
                                        </div>
                                        <input type="text" id="headquartersCity" name="headquartersCity"
                                            class="input-focus w-full pl-12 pr-4 py-4 border-2 border-gray-200 rounded-2xl focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-all duration-200 bg-gray-50/50"
                                            placeholder="Enter city" required
                                            value="<%= request.getParameter("headquartersCity") != null ? request.getParameter("headquartersCity") : "" %>">
                                    </div>
                                </div>

                                <!-- Headquarters Country -->
                                <div class="group">
                                    <label class="block text-gray-700 font-semibold mb-3 text-lg">Headquarters Country</label>
                                    <div class="relative">
                                        <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                            <i class="fas fa-flag text-gray-400"></i>
                                        </div>
                                        <select id="headquartersCountry" name="headquartersCountry"
                                            class="input-focus w-full pl-12 pr-10 py-4 border-2 border-gray-200 rounded-2xl focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-all duration-200 bg-gray-50/50 appearance-none" required>
                                            <option value="">Select Country</option>
                                            <%
                                            CountryDAO countryDAO = new CountryDAO();
                                            ResultSet countries = countryDAO.getAllCountries();
                                            String selectedCountry = request.getParameter("headquartersCountry");
                                            while (countries.next()) {
                                                int countryId = countries.getInt("country_id");
                                                String countryName = countries.getString("country_name");
                                                String selected = selectedCountry != null && selectedCountry.equals(String.valueOf(countryId)) ? "selected" : "";
                                            %>
                                            <option value="<%= countryId %>" <%= selected %>>
                                                <%= countryName %>
                                            </option>
                                            <%
                                            }
                                            %>
                                        </select>
                                        <div class="absolute inset-y-0 right-0 pr-4 flex items-center pointer-events-none">
                                            <i class="fas fa-chevron-down text-gray-400"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Description -->
                    <div class="group">
                        <label class="block text-gray-700 font-semibold mb-3 text-lg">Company Story</label>
                        <div class="relative">
                            <textarea id="description" name="description" rows="4"
                                class="input-focus w-full px-4 py-4 border-2 border-gray-200 rounded-2xl focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-all duration-200 bg-gray-50/50 resize-none"
                                placeholder="Tell us about your company's mission, values, and what makes you unique..." required><%= request.getParameter("description") != null ? request.getParameter("description") : "" %></textarea>
                        </div>
                        <div class="flex justify-between text-gray-500 text-sm mt-2">
                            <span>Describe your company in 200-500 words</span>
                            <span id="charCount">0 characters</span>
                        </div>
                    </div>

                    <!-- Verification -->
                    <div class="bg-gradient-to-r from-blue-50 to-purple-50 rounded-2xl p-6 border-2 border-blue-100">
                        <div class="flex items-center space-x-4">
                            <div class="w-12 h-12 bg-blue-100 rounded-2xl flex items-center justify-center">
                                <i class="fas fa-shield-check text-blue-600 text-xl"></i>
                            </div>
                            <div class="flex-1">
                                <h3 class="font-semibold text-gray-800 text-lg">Verification Badge</h3>
                                <p class="text-gray-600">Get verified to build trust with customers and partners</p>
                            </div>
                            <label class="relative inline-flex items-center cursor-pointer">
                                <input type="checkbox" id="isVerified" name="isVerified" value="true" 
                                    class="sr-only peer" <%= "true".equals(request.getParameter("isVerified")) ? "checked" : "" %>>
                                <div class="w-14 h-7 bg-gray-200 peer-focus:outline-none peer-focus:ring-4 peer-focus:ring-blue-300 rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-0.5 after:left-[4px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-6 after:w-6 after:transition-all peer-checked:bg-blue-600"></div>
                            </label>
                        </div>
                    </div>

                    <!-- Buttons -->
                    <div class="flex flex-col sm:flex-row gap-4 pt-8">
                        <button type="submit"
                            class="flex-1 bg-gradient-to-r from-blue-600 to-purple-700 hover:from-blue-700 hover:to-purple-800 text-white font-semibold py-4 px-8 rounded-2xl transition-all duration-200 transform hover:-translate-y-1 hover:shadow-xl flex items-center justify-center text-lg shadow-lg">
                            <i class="fas fa-paper-plane mr-3"></i> Launch Your Company Profile
                        </button>
                        <button type="reset"
                            class="flex-1 bg-gray-100 hover:bg-gray-200 text-gray-700 font-semibold py-4 px-8 rounded-2xl transition-all duration-200 border-2 border-gray-300 hover:border-gray-400 flex items-center justify-center text-lg">
                            <i class="fas fa-redo mr-3"></i> Start Over
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        // Character count for description
        document.getElementById('description').addEventListener('input', function() {
            document.getElementById('charCount').textContent = this.value.length + ' characters';
        });

        // Initialize character count on page load
        document.addEventListener('DOMContentLoaded', function() {
            const description = document.getElementById('description');
            document.getElementById('charCount').textContent = description.value.length + ' characters';
        });
    </script>
</body>
</html>