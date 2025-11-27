<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@page import="dao.CountryDAO"%>
<%@page import="java.sql.ResultSet"%>
<%@ page import="java.util.*"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%@page import="dao.JobDAO"%>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>TechCorp Solutions - Company Profile</title>
<script src="https://cdn.tailwindcss.com"></script>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: {
                            50: '#eff6ff',
                            100: '#dbeafe',
                            200: '#bfdbfe',
                            300: '#93c5fd',
                            400: '#60a5fa',
                            500: '#3b82f6',
                            600: '#2563eb',
                            700: '#1d4ed8',
                            800: '#1e40af',
                            900: '#1e3a8a',
                        }
                    },
                    animation: {
                        'bounce-subtle': 'bounce-subtle 2s infinite',
                    },
                    keyframes: {
                        'bounce-subtle': {
                            '0%, 100%': { transform: 'translateY(0)' },
                            '50%': { transform: 'translateY(-5px)' },
                        }
                    }
                }
            }
        }
    </script>
<style>
.gradient-border {
	position: relative;
}

.gradient-border::before {
	content: "";
	position: absolute;
	top: 0;
	left: 0;
	right: 0;
	height: 4px;
	background: linear-gradient(90deg, #ef4444, #10b981);
	border-radius: 8px 8px 0 0;
}

.hover-lift {
	transition: all 0.3s ease;
}

.hover-lift:hover {
	transform: translateY(-5px);
}

.backdrop-blur-custom {
	backdrop-filter: blur(8px);
}
</style>
</head>
<body class="bg-gray-50 text-gray-800 font-sans">
	<!-- NAVBAR -->
	<header
		class="bg-white shadow-sm sticky top-0 z-50 border-b border-gray-100">
		<div
			class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
			<a href="index.html" class="flex items-center space-x-2">
				<div
					class="w-10 h-10 rounded-full bg-blue-50 flex items-center justify-center">
					<i class="fas fa-briefcase text-blue-600 text-xl"></i>
				</div>
				<h1 class="text-2xl font-bold text-gray-800">JobPortal</h1>
			</a>
			<nav class="hidden md:flex space-x-6 text-gray-600 text-lg">
				<a href="Home.jsp"
					class="hover:text-blue-600 transition">Home</a>
				<a href="Featured_Jobs.jsp" class="hover:text-blue-600 transition">Jobs</a>
				<a href="companies.jsp" class="font-semibold text-blue-600 border-b-2 border-blue-600">Companies</a>
				<a href="profileuser.jsp" class="hover:text-blue-600 transition">Profile</a>
				<div class="relative group">
					<button class="flex items-center space-x-1 hover:text-blue-600">
						<i class="fas fa-user-circle"></i> <span>John Doe</span> <i
							class="fas fa-chevron-down text-sm"></i>
					</button>
					<div
						class="absolute right-0 mt-2 w-48 bg-white rounded-lg shadow-lg py-2 hidden group-hover:block border border-gray-100 z-50">
						<a href="dashboard.html"
							class="block px-4 py-2 text-gray-700 hover:bg-blue-50"><i
							class="fas fa-tachometer-alt mr-2"></i>Dashboard</a> <a
							href="profileuser.jsp"
							class="block px-4 py-2 text-gray-700 hover:bg-blue-50"><i
							class="fas fa-user-edit mr-2"></i>Edit Profile</a> <a
							href="applications.html"
							class="block px-4 py-2 text-gray-700 hover:bg-blue-50"><i
							class="fas fa-file-alt mr-2"></i>My Applications</a>
						<div class="border-t my-1"></div>
						<a href="index.html"
							class="block px-4 py-2 text-gray-700 hover:bg-blue-50"><i
							class="fas fa-sign-out-alt mr-2"></i>Logout</a>
					</div>
				</div>
			</nav>
			<button class="md:hidden text-gray-600 text-2xl">
				<i class="fas fa-bars"></i>
			</button>
		</div>
	</header>



	<div class="max-w-7xl mx-auto px-4 py-8">
		<!-- Company Header -->

		<!-- All java code HEre -->

		<%
		String compantIdsrt = request.getParameter("id");

		int companyId = Integer.parseInt(compantIdsrt);
		CountryDAO db = new CountryDAO();
		ResultSet rs = db.getCompanyById(companyId);

		String companyName = null;
		String companyLogoUrl = null;
		String websiteUrl = null;
		String companyDescription = null;
		String industry = null;
		int employeeCount = 0;
		int foundedYear = 0;
		String headquartersCity = null;
		String headquartersCountry = null;
		boolean isVerified = false;
	

		while (rs.next()) {
			companyName = rs.getString("company_name");
			companyLogoUrl = rs.getString("company_logo_url");
			websiteUrl = rs.getString("website_url");
			companyDescription = rs.getString("company_description");
			industry = rs.getString("industry");
			employeeCount = rs.getInt("employee_count");
			foundedYear = rs.getInt("founded_year");
			headquartersCity = rs.getString("headquarters_city");
			headquartersCountry = rs.getString("headquarters_country");
			isVerified = rs.getBoolean("is_verified");
		}
		String gmail =null;
		 gmail = db.createGmailWithSplit(companyName);
		%>


		<div
			class="bg-gradient-to-r from-gray-800 to-blue-700 text-white rounded-2xl shadow-xl mb-8 overflow-hidden gradient-border">
			<div
				class="p-8 flex flex-col md:flex-row items-center md:items-start">
				<div
					class="w-32 h-32 bg-white rounded-2xl flex items-center justify-center mr-0 md:mr-8 mb-6 md:mb-0 shadow-lg hover-lift">
					<i class="fas fa-building text-blue-600 text-5xl"></i>
				</div>
				<div class="flex-1 text-center md:text-left">
					<h1 class="text-4xl font-bold mb-2"><%=companyName%></h1>
					<p class="text-xl opacity-90 mb-4 max-w-2xl"><%=companyDescription%></p>
					<div
						class="inline-flex items-center bg-green-500 px-4 py-2 rounded-full text-sm font-medium mb-4 shadow">
						<i class="fas fa-check-circle mr-2"></i> Verified Company
					</div>
					<div
						class="flex flex-wrap gap-4 mt-4 justify-center md:justify-start">
						<div
							class="bg-white bg-opacity-15 backdrop-blur-custom px-4 py-3 rounded-xl text-center transition hover:bg-opacity-25 hover-lift">
							<div class="text-2xl font-bold"><%=employeeCount%>+
							</div>
							<div class="text-sm opacity-90">Employees</div>
						</div>
						<div
							class="bg-white bg-opacity-15 backdrop-blur-custom px-4 py-3 rounded-xl text-center transition hover:bg-opacity-25 hover-lift">
							<div class="text-2xl font-bold"><%=foundedYear%></div>
							<div class="text-sm opacity-90">Founded</div>
						</div>
						<div
							class="bg-white bg-opacity-15 backdrop-blur-custom px-4 py-3 rounded-xl text-center transition hover:bg-opacity-25 hover-lift">
							<div class="text-2xl font-bold">Global</div>
							<div class="text-sm opacity-90">Presence</div>
						</div>
						<div
							class="bg-white bg-opacity-15 backdrop-blur-custom px-4 py-3 rounded-xl text-center transition hover:bg-opacity-25 hover-lift">
							<div class="text-2xl font-bold">25+</div>
							<div class="text-sm opacity-90">Countries</div>
						</div>
					</div>
				</div>
			</div>
		</div>

		<div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
			<!-- Main Content -->
			<div class="lg:col-span-2 space-y-8">
				<!-- About Us Card -->
				<div
					class="bg-white rounded-2xl shadow-md p-6 transition hover:shadow-lg hover-lift">
					<h2
						class="text-2xl font-bold text-gray-800 mb-4 pb-3 border-b border-gray-200 flex items-center">
						<i class="fas fa-info-circle text-blue-500 mr-3"></i> About Us
					</h2>
					<p class="text-gray-600 mb-4 leading-relaxed">
						<%=companyDescription%>
					</p>
					<p class="text-gray-600 leading-relaxed">Our team of expert
						developers, designers, and strategists work together to deliver
						solutions that make a real impact. We believe in creating
						technology that is not only powerful but also accessible and
						user-friendly.</p>
				</div>

				<!-- What We Do Card -->
				<div
					class="bg-white rounded-2xl shadow-md p-6 transition hover:shadow-lg hover-lift">
					<h2
						class="text-2xl font-bold text-gray-800 mb-4 pb-3 border-b border-gray-200 flex items-center">
						<i class="fas fa-briefcase text-blue-500 mr-3"></i> What We Do
					</h2>
					<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
						<div>
							<div class="mb-4">
								<div class="font-semibold text-gray-800 mb-1 flex items-center">
									<i class="fas fa-industry text-blue-500 mr-2 w-5"></i> Industry
								</div>
								<div class="text-gray-600 ml-7"><%=industry%></div>
							</div>
							<div class="mb-4">
								<div class="font-semibold text-gray-800 mb-1 flex items-center">
									<i class="fas fa-users text-blue-500 mr-2 w-5"></i> Company
									Size
								</div>
								<div class="text-gray-600 ml-7"><%=employeeCount%>
									employees
								</div>
							</div>
						</div>
						<div>
							<div class="mb-4">
								<div class="font-semibold text-gray-800 mb-1 flex items-center">
									<i class="fas fa-tags text-blue-500 mr-2 w-5"></i> Specialties
								</div>
								<div class="flex flex-wrap gap-2 mt-2 ml-7">
									<span
										class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm transition hover:bg-blue-200 hover-lift">Software
										Development</span> <span
										class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm transition hover:bg-blue-200 hover-lift">Cloud
										Computing</span> <span
										class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm transition hover:bg-blue-200 hover-lift">AI
										& Machine Learning</span> <span
										class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm transition hover:bg-blue-200 hover-lift">Web
										Applications</span> <span
										class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm transition hover:bg-blue-200 hover-lift">Mobile
										Apps</span> <span
										class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm transition hover:bg-blue-200 hover-lift">Digital
										Transformation</span>
								</div>
							</div>
							<div class="mb-4">
								<div class="font-semibold text-gray-800 mb-1 flex items-center">
									<i class="fas fa-calendar-alt text-blue-500 mr-2 w-5"></i>
									Founded
								</div>
								<div class="text-gray-600 ml-7"><%=foundedYear%></div>
							</div>
						</div>
					</div>
				</div>

				<!-- Social Presence Card -->
				<div
					class="bg-white rounded-2xl shadow-md p-6 transition hover:shadow-lg hover-lift">
					<h2
						class="text-2xl font-bold text-gray-800 mb-4 pb-3 border-b border-gray-200 flex items-center">
						<i class="fas fa-chart-line text-blue-500 mr-3"></i> Social
						Presence
					</h2>
					<div class="grid grid-cols-2 md:grid-cols-4 gap-4">
						<div
							class="bg-gray-50 rounded-xl p-4 text-center transition hover:bg-blue-50 hover-lift">
							<i class="fab fa-linkedin text-blue-500 text-2xl mb-2"></i>
							<div class="text-xl font-bold text-gray-800">24.5K</div>
							<div class="text-sm text-gray-500">Followers</div>
						</div>
						<div
							class="bg-gray-50 rounded-xl p-4 text-center transition hover:bg-blue-50 hover-lift">
							<i class="fab fa-twitter text-blue-400 text-2xl mb-2"></i>
							<div class="text-xl font-bold text-gray-800">18.2K</div>
							<div class="text-sm text-gray-500">Followers</div>
						</div>
						<div
							class="bg-gray-50 rounded-xl p-4 text-center transition hover:bg-blue-50 hover-lift">
							<i class="fab fa-facebook text-blue-600 text-2xl mb-2"></i>
							<div class="text-xl font-bold text-gray-800">42.7K</div>
							<div class="text-sm text-gray-500">Likes</div>
						</div>
						<div
							class="bg-gray-50 rounded-xl p-4 text-center transition hover:bg-blue-50 hover-lift">
							<i class="fab fa-instagram text-pink-500 text-2xl mb-2"></i>
							<div class="text-xl font-bold text-gray-800">15.3K</div>
							<div class="text-sm text-gray-500">Followers</div>
						</div>
					</div>
				</div>
			</div>

			<!-- Sidebar -->
			<div class="space-y-8">
				<!-- Location Card -->
				<div
					class="bg-white rounded-2xl shadow-md p-6 transition hover:shadow-lg hover-lift">
					<h2
						class="text-2xl font-bold text-gray-800 mb-4 pb-3 border-b border-gray-200 flex items-center">
						<i class="fas fa-map-marker-alt text-blue-500 mr-3"></i> Location
					</h2>
					<div class="space-y-4">
						<div>
							<div class="font-semibold text-gray-800 mb-1 flex items-center">
								<i class="fas fa-building text-blue-500 mr-2"></i> Headquarters
							</div>
							<div class="text-gray-600 ml-7"><%=headquartersCity%>,
								<%=headquartersCountry%></div>
						</div>
						<div>
							<div class="font-semibold text-gray-800 mb-1 flex items-center">
								<i class="fas fa-globe-americas text-blue-500 mr-2"></i> Global
								Offices
							</div>
							<div class="text-gray-600 ml-7">New York, London, Tokyo,
								Sydney</div>
						</div>
					</div>
				</div>

				<!-- Contact Card -->
				<div
					class="bg-white rounded-2xl shadow-md p-6 transition hover:shadow-lg hover-lift">
					<h2
						class="text-2xl font-bold text-gray-800 mb-4 pb-3 border-b border-gray-200 flex items-center">
						<i class="fas fa-address-card text-blue-500 mr-3"></i> Contact
					</h2>
					<div class="space-y-4">
						<div class="flex items-center">
							<i class="fas fa-globe text-blue-500 w-6"></i> <span
								class="ml-3 text-gray-600"><%=websiteUrl%></span>
						</div>
						<div class="flex items-center">
							<i class="fas fa-envelope text-blue-500 w-6"></i> <span
								class="ml-3 text-gray-600"><%=gmail%></span>
						</div>
						<div class="flex items-center">
							<i class="fas fa-phone text-blue-500 w-6"></i> <span
								class="ml-3 text-gray-600">+1 (555) 123-4567</span>
						</div>
						<div class="flex items-center">
							<i class="fab fa-linkedin text-blue-500 w-6"></i> <span
								class="ml-3 text-gray-600"><%=companyName%></span>
						</div>

						<!-- Follow Section -->
						<div
							class="flex items-center justify-between mt-6 pt-4 border-t border-gray-200">
							<div
								class="flex items-center bg-blue-50 text-blue-700 px-4 py-2 rounded-full font-medium">
								<i class="fas fa-users mr-2"></i> <span id="followerCount">12,847</span>
								followers
							</div>
							<button id="followButton"
								class="flex items-center bg-green-500 hover:bg-green-600 text-white px-4 py-2 rounded-lg font-medium transition shadow hover:shadow-md">
								<i class="fas fa-plus mr-2"></i> Follow
							</button>
						</div>

						<a href="<%=websiteUrl%>"
							class="flex items-center justify-center w-full bg-blue-500 hover:bg-blue-600 text-white py-3 rounded-lg font-medium transition shadow hover:shadow-md mt-4">
							<i class="fas fa-external-link-alt mr-2"></i> Visit Website
						</a> <a href="#"
							class="flex items-center justify-center w-full bg-red-500 hover:bg-red-600 text-white py-3 rounded-lg font-medium transition shadow hover:shadow-md">
							<i class="fas fa-briefcase mr-2"></i> View Job Openings
						</a>
					</div>
				</div>

				<!-- Culture & Values Card -->
				<div
					class="bg-white rounded-2xl shadow-md p-6 transition hover:shadow-lg hover-lift">
					<h2
						class="text-2xl font-bold text-gray-800 mb-4 pb-3 border-b border-gray-200 flex items-center">
						<i class="fas fa-award text-blue-500 mr-3"></i> Culture & Values
					</h2>
					<div class="flex flex-wrap gap-2">
						<span
							class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm transition hover:bg-blue-200 hover-lift">Innovation</span>
						<span
							class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm transition hover:bg-blue-200 hover-lift">Collaboration</span>
						<span
							class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm transition hover:bg-blue-200 hover-lift">Work-Life
							Balance</span> <span
							class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm transition hover:bg-blue-200 hover-lift">Diversity
							& Inclusion</span> <span
							class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm transition hover:bg-blue-200 hover-lift">Continuous
							Learning</span> <span
							class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm transition hover:bg-blue-200 hover-lift">Customer
							Focus</span>
					</div>
				</div>
			</div>
		</div>

		<!-- Footer -->
		<footer
			class="text-center mt-12 py-6 text-gray-500 border-t border-gray-200">
			<p>&copy; <%=companyName%>. All rights reserved.</p>
			<p class="mt-2">This is a static HTML demonstration page with
				interactive elements.</p>
		</footer>
	</div>

	<!-- Floating Action Button -->
	<div class="fixed bottom-8 right-8 z-40">
		<button
			class="w-14 h-14 bg-blue-500 hover:bg-blue-600 text-white rounded-full flex items-center justify-center shadow-lg transition hover:shadow-xl hover:scale-110">
			<i class="fas fa-share-alt text-xl"></i>
		</button>
	</div>

	<script>
        document.addEventListener('DOMContentLoaded', function() {
            const followButton = document.getElementById('followButton');
            const followerCount = document.getElementById('followerCount');
            let isFollowing = false;
            let followers = 12847;
            
            followButton.addEventListener('click', function() {
                if (isFollowing) {
                    // Unfollow
                    followers--;
                    followButton.innerHTML = '<i class="fas fa-plus mr-2"></i> Follow';
                    followButton.classList.remove('bg-gray-100', 'text-gray-800', 'border', 'border-gray-300');
                    followButton.classList.add('bg-green-500', 'text-white');
                    isFollowing = false;
                } else {
                    // Follow
                    followers++;
                    followButton.innerHTML = '<i class="fas fa-check mr-2"></i> Following';
                    followButton.classList.remove('bg-green-500', 'text-white');
                    followButton.classList.add('bg-gray-100', 'text-gray-800', 'border', 'border-gray-300');
                    isFollowing = true;
                }
                
                // Format number with commas
                followerCount.textContent = followers.toLocaleString();
                
                // Add a subtle animation to the follower count
                followerCount.parentElement.classList.add('animate-bounce-subtle');
                setTimeout(() => {
                    followerCount.parentElement.classList.remove('animate-bounce-subtle');
                }, 600);
            });
            
            // Add hover effect to cards
            const cards = document.querySelectorAll('.hover-lift');
            cards.forEach(card => {
                card.addEventListener('mouseenter', () => {
                    card.style.transform = 'translateY(-5px)';
                });
                
                card.addEventListener('mouseleave', () => {
                    card.style.transform = 'translateY(0)';
                });
            });
        });
    </script>
</body>
</html>