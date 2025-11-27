<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="dao.*"%>
<%@page import="java.sql.ResultSet"%>
<%@ page import="java.util.*"%>
<%@ page import="java.time.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Companies - JobPortal</title>
<script src="https://cdn.tailwindcss.com"></script>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
	rel="stylesheet">
<style>
* {
	font-family: 'Inter', sans-serif;
}

.hero-gradient {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.card-hover {
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
}

.card-hover:hover {
	transform: translateY(-5px);
	box-shadow: 0 20px 40px -10px rgba(0, 0, 0, 0.15);
}

.company-card {
	transition: all 0.3s ease;
	border-left: 4px solid transparent;
}

.company-card:hover {
	border-left-color: #667eea;
	transform: translateX(5px);
}

.nav-link {
	position: relative;
}

.nav-link::after {
	content: '';
	position: absolute;
	width: 0;
	height: 2px;
	bottom: -5px;
	left: 0;
	background-color: white;
	transition: width 0.3s ease;
}

.nav-link:hover::after {
	width: 100%;
}

.fade-in {
	animation: fadeIn 0.8s ease-in;
}

@
keyframes fadeIn {from { opacity:0;
	transform: translateY(20px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
.slide-in {
	animation: slideIn 0.6s ease-out;
}

@
keyframes slideIn {from { transform:translateX(-20px);
	opacity: 0;
}

to {
	transform: translateX(0);
	opacity: 1;
}

}
.industry-tag {
	transition: all 0.2s ease;
}

.industry-tag:hover {
	transform: scale(1.05);
}

.filter-option {
	transition: all 0.2s ease;
}

.filter-option:hover {
	background-color: #f7fafc;
	transform: translateX(5px);
}

.stats-counter {
	transition: all 0.3s ease;
}

.stats-counter:hover {
	transform: scale(1.05);
}

.glass-effect {
	background: rgba(255, 255, 255, 0.1);
	backdrop-filter: blur(12px);
	border: 1px solid rgba(255, 255, 255, 0.2);
}
</style>
</head>
<body class="bg-gray-50 text-gray-800">
	<%
	CountryDAO db = new CountryDAO();
	int totalcompany = db.getTotalCompany();
	%>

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
				<a href="Home.jsp" class="hover:text-primary-600 transition">Home</a>
				<a href="Featured_Jobs.jsp"
					class="hover:text-primary-600 transition">Jobs</a> <a
					href="companies.jsp"
					class="font-semibold text-primary-600 border-b-2 border-primary-600">Companies</a>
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


	<!--  	<div>
			<a id="backBtn" role="button" href="#" onclick="goBack(event)"
				class="inline-flex items-center gap-2 px-4 py-2 rounded-xl border border-gray-300 
            bg-white text-gray-700 shadow-sm 
            hover:bg-gray-100 hover:border-gray-400 
            transition-all duration-200 active:scale-95">

			 <svg xmlns="http://www.w3.org/2000/svg"
					class="h-5 w-5 transition-transform duration-200 group-hover:-translate-x-1"
					fill="none" viewBox="0 0 24 24" stroke="currentColor"
					stroke-width="2">
      <path stroke-linecap="round" stroke-linejoin="round"
						d="M15 19l-7-7 7-7" />
    </svg> <span class="font-medium"></span>
			</a>
		</div>

-->





	<!-- HERO SECTION -->
	<section class="hero-gradient text-white py-16">

		<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
			<div class="text-center mb-8 fade-in">
				<h1 class="text-4xl md:text-5xl font-bold mb-4">Explore Top
					Companies</h1>
				<p class="text-xl max-w-2xl mx-auto text-purple-100">Discover
					organizations that match your values and career goals</p>
			</div>

			<!-- SEARCH BAR -->
			<div class="bg-white rounded-2xl shadow-2xl p-6 max-w-4xl mx-auto">
				<div class="grid grid-cols-1 md:grid-cols-4 gap-4">
					<div class="md:col-span-2">
						<div
							class="flex items-center space-x-3 p-3 rounded-lg border border-gray-300 focus-within:border-purple-500 focus-within:ring-2 focus-within:ring-purple-200">
							<i class="fas fa-search text-gray-400"></i> <input type="text"
								placeholder="Search companies by name, industry, or location"
								class="flex-1 outline-none text-gray-700 placeholder-gray-500">
						</div>
					</div>
					<div>
						<select
							class="w-full p-3 rounded-lg border border-gray-300 focus:border-purple-500 focus:ring-2 focus:ring-purple-200 text-gray-700">
							<option value="">All Industries</option>
							<option value="technology">Technology</option>
							<option value="finance">Finance</option>
							<option value="healthcare">Healthcare</option>
							<option value="retail">Retail</option>
							<option value="manufacturing">Manufacturing</option>
						</select>
					</div>
					<div>
						<select
							class="w-full p-3 rounded-lg border border-gray-300 focus:border-purple-500 focus:ring-2 focus:ring-purple-200 text-gray-700">
							<option value="">All Sizes</option>
							<option value="startup">Startup (1-50)</option>
							<option value="small">Small (51-200)</option>
							<option value="medium">Medium (201-1000)</option>
							<option value="large">Large (1000+)</option>
						</select>
					</div>
				</div>

				<!-- QUICK FILTERS -->
				<div class="flex flex-wrap gap-3 mt-6">
					<span class="text-gray-700 text-sm font-medium">Popular
						Industries:</span>
					<button
						class="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-sm hover:bg-purple-200 transition industry-tag">Technology</button>
					<button
						class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm hover:bg-gray-200 transition industry-tag">Finance</button>
					<button
						class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm hover:bg-gray-200 transition industry-tag">Healthcare</button>
					<button
						class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm hover:bg-gray-200 transition industry-tag">E-commerce</button>
				</div>
			</div>
		</div>
	</section>

	<!-- STATS SECTION -->
	<section class="py-12 bg-white">
		<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
			<div class="grid grid-cols-2 md:grid-cols-4 gap-8">
				<div class="text-center stats-counter p-6 rounded-xl">
					<div class="text-3xl font-bold text-purple-600 mb-2"><%=totalcompany%></div>
					<div class="text-gray-600">Companies</div>
				</div>
				<div class="text-center stats-counter p-6 rounded-xl">
					<div class="text-3xl font-bold text-blue-600 mb-2">95%</div>
					<div class="text-gray-600">Verified Profiles</div>
				</div>
				<div class="text-center stats-counter p-6 rounded-xl">
					<div class="text-3xl font-bold text-green-600 mb-2">50K+</div>
					<div class="text-gray-600">Active Jobs</div>
				</div>
				<div class="text-center stats-counter p-6 rounded-xl">
					<div class="text-3xl font-bold text-orange-600 mb-2">4.2/5</div>
					<div class="text-gray-600">Avg. Company Rating</div>
				</div>
			</div>
		</div>
	</section>

	<!-- MAIN CONTENT -->
	<main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
		<div class="flex flex-col lg:flex-row gap-8">

			<!-- FILTERS SIDEBAR -->
			<div class="lg:w-1/4">
				<div class="bg-white rounded-xl shadow-sm p-6 sticky top-24">
					<div class="flex justify-between items-center mb-6">


						<!--  industry -->


						<div class="mb-6">
							<h4 class="font-medium text-gray-700 mb-3">Industry</h4>




							<div class="space-y-2 max-h-48 overflow-y-auto pr-2">
								<%
								CountryDAO cd = new CountryDAO();
								ResultSet cm = cd.getAllIndustries();
								String industy1 = null;

								int industryCount = cd.getTotalCompanyindust();

								while (cm.next()) {
									industy1 = cm.getString("industry");
								%>

								<label
									class="flex items-center filter-option p-2 rounded-lg cursor-pointer <%=industryCount%>">
									<input type="checkbox"
									class="rounded text-purple-600 focus:ring-purple-500 industry-checkbox"
									value="<%=industy1%>"> <span
									class="ml-3 text-gray-700 text-sm"><%=industy1%></span> <span
									class="ml-auto text-gray-500 text-xs"><%=industryCount%></span>
								</label>

								<%
								}
								%>
							</div>



						</div>

					</div>



					<!-- Industry Filter 
					<div class="mb-6">
						<h4 class="font-medium text-gray-700 mb-3">Industry</h4>
						<div class="space-y-2">
							<label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500" checked>
								<span class="ml-3 text-gray-700">Technology</span> <span
								class="ml-auto text-gray-500 text-sm">2,345</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Finance</span> <span
								class="ml-auto text-gray-500 text-sm">1,876</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Healthcare</span> <span
								class="ml-auto text-gray-500 text-sm">1,234</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Retail</span> <span
								class="ml-auto text-gray-500 text-sm">987</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Manufacturing</span> <span
								class="ml-auto text-gray-500 text-sm">765</span>
							</label>
						</div>
					</div> -->
					<!-- Search Box 
						<div class="relative mb-3">
					<i
						class="fas fa-search absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 text-sm"></i>
					<input type="text"
						class="w-full pl-9 pr-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-1 focus:ring-purple-500 focus:border-purple-500 text-sm"
						placeholder="Search industries..." id="industrySearch">
				</div>
					
					
					-->

					<!-- Company Size Filter -->
					<div class="mb-6">
						<h4 class="font-medium text-gray-700 mb-3">Company Size</h4>
						<div class="space-y-2">
							<label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Startup (1-50)</span> <span
								class="ml-auto text-gray-500 text-sm">3,456</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500" checked>
								<span class="ml-3 text-gray-700">Small (51-200)</span> <span
								class="ml-auto text-gray-500 text-sm">2,987</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Medium (201-1000)</span> <span
								class="ml-auto text-gray-500 text-sm">2,123</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Large (1000+)</span> <span
								class="ml-auto text-gray-500 text-sm">1,543</span>
							</label>
						</div>
					</div>

					<!-- Location Filter -->
					<div class="mb-6">
						<h4 class="font-medium text-gray-700 mb-3">Location</h4>




						<div class="space-y-2 max-h-48 overflow-y-auto pr-2">
							<%
							String countyName = null;
							int countryid = 0;
							int count = 0;

							ResultSet rp = cd.getAllcountyrs();
							while (rp.next()) {
								countyName = rp.getString("headquarters_country");
								//countryid = rp.getInt("country_id");
								count++;
							%>

							<label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer <%=count%>">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500 industry-checkbox" value ="<%= countyName%>"<%=countyName%>">
								<span class="ml-3 text-gray-700 text-sm"><%=countyName%></span>
								<span class="ml-auto text-gray-500 text-xs"><%=industryCount%></span>
							</label>

							<%
							}
							%>
						</div>



					</div>





					<!-- 	<div class="mb-6">
						<h4 class="font-medium text-gray-700 mb-3">Location</h4>
						<div class="space-y-2">
							<label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500" checked>
								<span class="ml-3 text-gray-700">United States</span> <span
								class="ml-auto text-gray-500 text-sm">6,543</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">United Kingdom</span> <span
								class="ml-auto text-gray-500 text-sm">1,234</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Canada</span> <span
								class="ml-auto text-gray-500 text-sm">987</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Germany</span> <span
								class="ml-auto text-gray-500 text-sm">876</span>
							</label>
						</div>
					</div> -->

					<!-- Rating Filter -->
					<div>
						<h4 class="font-medium text-gray-700 mb-3">Company Rating</h4>
						<div class="space-y-2">
							<label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="radio" name="rating"
								class="text-purple-600 focus:ring-purple-500" checked> <span
								class="ml-3 text-gray-700">Any Rating</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="radio" name="rating"
								class="text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">4.0+ Stars</span> <span
								class="ml-auto text-gray-500 text-sm">3,456</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="radio" name="rating"
								class="text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">3.5+ Stars</span> <span
								class="ml-auto text-gray-500 text-sm">5,678</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="radio" name="rating"
								class="text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">3.0+ Stars</span> <span
								class="ml-auto text-gray-500 text-sm">7,890</span>
							</label>
						</div>
					</div>
				</div>
			</div>

			<!-- COMPANIES LISTING -->
			<div class="lg:w-3/4">
				<div
					class="flex flex-col sm:flex-row justify-between items-start sm:items-center mb-6 gap-4">
					<div>
						<h2 class="text-2xl font-bold text-gray-800"><%=totalcompany%>
							Companies
						</h2>
						<p class="text-gray-600">Based on your preferences and filters</p>
					</div>
					<div class="flex items-center space-x-4">
						<div class="flex items-center space-x-2">
							<span class="text-gray-700 text-sm">Sort by:</span> <select
								class="border border-gray-300 rounded-lg px-3 py-2 text-sm focus:border-purple-500 focus:ring-2 focus:ring-purple-200">
								<option>Most Popular</option>
								<option>Highest Rated</option>
								<option>Most Jobs</option>
								<option>Alphabetical</option>
							</select>
						</div>
						<div class="flex space-x-2">
							<button
								class="p-2 border border-gray-300 rounded-lg text-gray-600 hover:bg-gray-50">
								<i class="fas fa-th-large"></i>
							</button>
							<button
								class="p-2 border border-purple-300 bg-purple-50 rounded-lg text-purple-600">
								<i class="fas fa-list"></i>
							</button>
						</div>
					</div>
				</div>

				<!-- FEATURED COMPANIES -->
				<div class="mb-8">
					<h3 class="text-xl font-semibold text-gray-800 mb-4">Featured
						Companies</h3>
					<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
						<!-- Featured Company 1 -->
						<div
							class="bg-gradient-to-r from-purple-500 to-purple-700 rounded-2xl p-6 text-white card-hover">
							<div class="flex items-start justify-between mb-4">
								<div class="flex items-center space-x-4">
									<div
										class="w-16 h-16 bg-white rounded-xl flex items-center justify-center shadow-md">
										<span class="text-purple-700 font-bold text-xl">TC</span>
									</div>
									<div>
										<h4 class="text-xl font-semibold">TechCorp</h4>
										<p class="text-purple-200">Technology • 1,000+ employees</p>
									</div>
								</div>
								<span
									class="bg-white bg-opacity-20 px-3 py-1 rounded-full text-sm">Featured</span>
							</div>
							<p class="text-purple-100 mb-4">Leading technology company
								specializing in AI and cloud solutions. Innovation-driven
								culture with global presence.</p>
							<div class="flex justify-between items-center">
								<div class="flex items-center space-x-2">
									<div class="flex text-yellow-300">
										<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
											class="fas fa-star"></i> <i class="fas fa-star"></i> <i
											class="fas fa-star-half-alt"></i>
									</div>
									<span class="text-sm">4.5</span>
								</div>
								<div class="text-sm">
									<span class="font-semibold">124</span> open jobs
								</div>
							</div>
						</div>

						<!-- Featured Company 2 -->
						<div
							class="bg-gradient-to-r from-blue-500 to-blue-700 rounded-2xl p-6 text-white card-hover">
							<div class="flex items-start justify-between mb-4">
								<div class="flex items-center space-x-4">
									<div
										class="w-16 h-16 bg-white rounded-xl flex items-center justify-center shadow-md">
										<span class="text-blue-700 font-bold text-xl">IS</span>
									</div>
									<div>
										<h4 class="text-xl font-semibold">InnovateSoft</h4>
										<p class="text-blue-200">Software • 500+ employees</p>
									</div>
								</div>
								<span
									class="bg-white bg-opacity-20 px-3 py-1 rounded-full text-sm">Featured</span>
							</div>
							<p class="text-blue-100 mb-4">Fast-growing software company
								focused on enterprise solutions and digital transformation
								services.</p>
							<div class="flex justify-between items-center">
								<div class="flex items-center space-x-2">
									<div class="flex text-yellow-300">
										<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
											class="fas fa-star"></i> <i class="fas fa-star"></i> <i
											class="fas fa-star"></i>
									</div>
									<span class="text-sm">4.8</span>
								</div>
								<div class="text-sm">
									<span class="font-semibold">87</span> open jobs
								</div>
							</div>
						</div>
					</div>
				</div>


				<!-- All JAVA codde -->
				<%
				int id = 0;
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

				ResultSet rs = db.getAllCompanies();

				while (rs.next()) {
					id = rs.getInt("company_id");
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

					String companyInitials = companyName.length() >= 2
					? companyName.substring(0, 2).toUpperCase()
					: companyName.toUpperCase();
				%>

				<div class="space-y-6">
					<!-- Company 1 -->
					<div class="bg-white rounded-xl shadow-sm p-6 company-card"
						onclick="openJob(<%=id%>)">
						<div class="flex flex-col lg:flex-row lg:items-start gap-4">
							<div
								class="w-20 h-20 bg-gradient-to-r from-purple-400 to-purple-600 rounded-xl flex items-center justify-center text-white font-bold text-xl">
								<%=companyInitials%></div>
							<div class="flex-1">
								<div
									class="flex flex-col lg:flex-row lg:items-start lg:justify-between gap-2 mb-4">
									<div>
										<h3
											class="text-xl font-semibold text-gray-800 hover:text-purple-600 cursor-pointer"><%=companyName%></h3>
										<p class="text-gray-600 mt-1"><%=industry%>
											•
											<%=headquartersCountry%>, •
											<%=employeeCount%>+ employees
										</p>
									</div>
									<div class="flex items-center space-x-2">
										<div class="flex text-yellow-400">
											<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
												class="fas fa-star"></i> <i class="fas fa-star"></i> <i
												class="fas fa-star-half-alt"></i>
										</div>
										<span class="text-gray-600">4.5</span>
									</div>
								</div>
								<p class="text-gray-700 mb-4"><%=companyDescription.length() > 200 ? companyDescription.substring(0, 200) + "..." : companyDescription%></p>
								<div class="flex flex-wrap gap-2 mb-4">
									<span
										class="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-sm">AI
										& Machine Learning</span> <span
										class="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-sm">Cloud
										Computing</span> <span
										class="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-sm">Enterprise
										Software</span>
								</div>
								<div
									class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
									<div class="flex items-center space-x-4 text-sm text-gray-600">
										<span><i class="fas fa-briefcase mr-1"></i> 124 open
											jobs</span> <span><i class="fas fa-users mr-1"></i> <%=employeeCount%>+
											employees</span> <span class="text-green-600 font-medium"><i
											class="fas fa-check-circle mr-1"></i> Verified</span>
									</div>
									<div class="flex space-x-2">
										<button
											class="p-2 border border-gray-300 rounded-lg text-gray-600 hover:bg-gray-50">
											<i class="far fa-bookmark"></i>
										</button>
										<button
											class="bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition font-semibold">
											View Company</button>
									</div>
								</div>
							</div>
						</div>
					</div>






					<%
					}
					%>


					<!-- COMPANIES LIST -->
					<div class="space-y-6">
						<!-- Company 1 -->
						<div class="bg-white rounded-xl shadow-sm p-6 company-card">
							<div class="flex flex-col lg:flex-row lg:items-start gap-4">
								<div
									class="w-20 h-20 bg-gradient-to-r from-purple-400 to-purple-600 rounded-xl flex items-center justify-center text-white font-bold text-xl">
									TC</div>
								<div class="flex-1">
									<div
										class="flex flex-col lg:flex-row lg:items-start lg:justify-between gap-2 mb-4">
										<div>
											<h3
												class="text-xl font-semibold text-gray-800 hover:text-purple-600 cursor-pointer">TechCorp</h3>
											<p class="text-gray-600 mt-1">Technology • San Francisco,
												CA • 1,000+ employees</p>
										</div>
										<div class="flex items-center space-x-2">
											<div class="flex text-yellow-400">
												<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
													class="fas fa-star"></i> <i class="fas fa-star"></i> <i
													class="fas fa-star-half-alt"></i>
											</div>
											<span class="text-gray-600">4.5</span>
										</div>
									</div>
									<p class="text-gray-700 mb-4">Leading technology company
										specializing in AI and cloud solutions. We're committed to
										innovation and creating products that change the world.</p>
									<div class="flex flex-wrap gap-2 mb-4">
										<span
											class="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-sm">AI
											& Machine Learning</span> <span
											class="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-sm">Cloud
											Computing</span> <span
											class="bg-purple-100 text-purple-700 px-3 py-1 rounded-full text-sm">Enterprise
											Software</span>
									</div>
									<div
										class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
										<div class="flex items-center space-x-4 text-sm text-gray-600">
											<span><i class="fas fa-briefcase mr-1"></i> 124 open
												jobs</span> <span><i class="fas fa-users mr-1"></i> 1,000+
												employees</span> <span class="text-green-600 font-medium"><i
												class="fas fa-check-circle mr-1"></i> Verified</span>
										</div>
										<div class="flex space-x-2">
											<button
												class="p-2 border border-gray-300 rounded-lg text-gray-600 hover:bg-gray-50">
												<i class="far fa-bookmark"></i>
											</button>
											<button
												class="bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition font-semibold">
												View Company</button>
										</div>
									</div>
								</div>
							</div>
						</div>

						<!-- Company 2 -->
						<div class="bg-white rounded-xl shadow-sm p-6 company-card">
							<div class="flex flex-col lg:flex-row lg:items-start gap-4">
								<div
									class="w-20 h-20 bg-gradient-to-r from-blue-400 to-blue-600 rounded-xl flex items-center justify-center text-white font-bold text-xl">
									IS</div>
								<div class="flex-1">
									<div
										class="flex flex-col lg:flex-row lg:items-start lg:justify-between gap-2 mb-4">
										<div>
											<h3
												class="text-xl font-semibold text-gray-800 hover:text-blue-600 cursor-pointer">InnovateSoft</h3>
											<p class="text-gray-600 mt-1">Software • New York, NY •
												500+ employees</p>
										</div>
										<div class="flex items-center space-x-2">
											<div class="flex text-yellow-400">
												<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
													class="fas fa-star"></i> <i class="fas fa-star"></i> <i
													class="fas fa-star"></i>
											</div>
											<span class="text-gray-600">4.8</span>
										</div>
									</div>
									<p class="text-gray-700 mb-4">Fast-growing software company
										focused on enterprise solutions and digital transformation
										services. Our culture emphasizes collaboration and continuous
										learning.</p>
									<div class="flex flex-wrap gap-2 mb-4">
										<span
											class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm">Enterprise
											Software</span> <span
											class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm">Digital
											Transformation</span> <span
											class="bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-sm">SaaS</span>
									</div>
									<div
										class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
										<div class="flex items-center space-x-4 text-sm text-gray-600">
											<span><i class="fas fa-briefcase mr-1"></i> 87 open
												jobs</span> <span><i class="fas fa-users mr-1"></i> 500+
												employees</span> <span class="text-green-600 font-medium"><i
												class="fas fa-check-circle mr-1"></i> Verified</span>
										</div>
										<div class="flex space-x-2">
											<button
												class="p-2 border border-gray-300 rounded-lg text-gray-600 hover:bg-gray-50">
												<i class="far fa-bookmark"></i>
											</button>
											<button
												class="bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition font-semibold">
												View Company</button>
										</div>
									</div>
								</div>
							</div>
						</div>

						<!-- Company 3 -->
						<div class="bg-white rounded-xl shadow-sm p-6 company-card">
							<div class="flex flex-col lg:flex-row lg:items-start gap-4">
								<div
									class="w-20 h-20 bg-gradient-to-r from-green-400 to-green-600 rounded-xl flex items-center justify-center text-white font-bold text-xl">
									DS</div>
								<div class="flex-1">
									<div
										class="flex flex-col lg:flex-row lg:items-start lg:justify-between gap-2 mb-4">
										<div>
											<h3
												class="text-xl font-semibold text-gray-800 hover:text-green-600 cursor-pointer">DataSystems</h3>
											<p class="text-gray-600 mt-1">Data Analytics • Austin, TX
												• 250+ employees</p>
										</div>
										<div class="flex items-center space-x-2">
											<div class="flex text-yellow-400">
												<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
													class="fas fa-star"></i> <i class="fas fa-star"></i> <i
													class="far fa-star"></i>
											</div>
											<span class="text-gray-600">4.0</span>
										</div>
									</div>
									<p class="text-gray-700 mb-4">Data-driven company providing
										analytics solutions to businesses worldwide. We help
										organizations make informed decisions through data insights.</p>
									<div class="flex flex-wrap gap-2 mb-4">
										<span
											class="bg-green-100 text-green-700 px-3 py-1 rounded-full text-sm">Data
											Analytics</span> <span
											class="bg-green-100 text-green-700 px-3 py-1 rounded-full text-sm">Business
											Intelligence</span> <span
											class="bg-green-100 text-green-700 px-3 py-1 rounded-full text-sm">Machine
											Learning</span>
									</div>
									<div
										class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
										<div class="flex items-center space-x-4 text-sm text-gray-600">
											<span><i class="fas fa-briefcase mr-1"></i> 56 open
												jobs</span> <span><i class="fas fa-users mr-1"></i> 250+
												employees</span> <span class="text-green-600 font-medium"><i
												class="fas fa-check-circle mr-1"></i> Verified</span>
										</div>
										<div class="flex space-x-2">
											<button
												class="p-2 border border-gray-300 rounded-lg text-gray-600 hover:bg-gray-50">
												<i class="far fa-bookmark"></i>
											</button>
											<button
												class="bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition font-semibold">
												View Company</button>
										</div>
									</div>
								</div>
							</div>
						</div>

						<!-- Company 4 -->
						<div class="bg-white rounded-xl shadow-sm p-6 company-card">
							<div class="flex flex-col lg:flex-row lg:items-start gap-4">
								<div
									class="w-20 h-20 bg-gradient-to-r from-orange-400 to-orange-600 rounded-xl flex items-center justify-center text-white font-bold text-xl">
									WS</div>
								<div class="flex-1">
									<div
										class="flex flex-col lg:flex-row lg:items-start lg:justify-between gap-2 mb-4">
										<div>
											<h3
												class="text-xl font-semibold text-gray-800 hover:text-orange-600 cursor-pointer">WebSolutions</h3>
											<p class="text-gray-600 mt-1">Web Development • Seattle,
												WA • 150+ employees</p>
										</div>
										<div class="flex items-center space-x-2">
											<div class="flex text-yellow-400">
												<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
													class="fas fa-star"></i> <i class="fas fa-star"></i> <i
													class="fas fa-star-half-alt"></i>
											</div>
											<span class="text-gray-600">4.3</span>
										</div>
									</div>
									<p class="text-gray-700 mb-4">Full-service web development
										agency creating digital experiences for clients across various
										industries. We value creativity and technical excellence.</p>
									<div class="flex flex-wrap gap-2 mb-4">
										<span
											class="bg-orange-100 text-orange-700 px-3 py-1 rounded-full text-sm">Web
											Development</span> <span
											class="bg-orange-100 text-orange-700 px-3 py-1 rounded-full text-sm">UX/UI
											Design</span> <span
											class="bg-orange-100 text-orange-700 px-3 py-1 rounded-full text-sm">E-commerce</span>
									</div>
									<div
										class="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
										<div class="flex items-center space-x-4 text-sm text-gray-600">
											<span><i class="fas fa-briefcase mr-1"></i> 42 open
												jobs</span> <span><i class="fas fa-users mr-1"></i> 150+
												employees</span> <span class="text-green-600 font-medium"><i
												class="fas fa-check-circle mr-1"></i> Verified</span>
										</div>
										<div class="flex space-x-2">
											<button
												class="p-2 border border-gray-300 rounded-lg text-gray-600 hover:bg-gray-50">
												<i class="far fa-bookmark"></i>
											</button>
											<button
												class="bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition font-semibold">
												View Company</button>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>

					<!-- PAGINATION -->

				</div>
			</div>
	</main>

	<!-- CTA SECTION -->
	<section
		class="py-16 bg-gradient-to-r from-purple-600 to-purple-800 text-white">
		<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
			<h2 class="text-3xl md:text-4xl font-bold mb-4">Looking for
				Talent?</h2>
			<p class="text-xl mb-8 max-w-2xl mx-auto text-purple-100">Join
				thousands of companies hiring top talent through JobPortal</p>
			<div class="flex flex-col sm:flex-row justify-center gap-4">
				<button
					class="bg-white text-purple-600 px-8 py-4 rounded-lg font-semibold hover:bg-gray-100 transition shadow-lg flex items-center justify-center space-x-2">
					<i class="fas fa-building"></i> <span>Post a Job</span>
				</button>
				<button
					class="border-2 border-white text-white px-8 py-4 rounded-lg font-semibold hover:bg-white hover:text-purple-600 transition flex items-center justify-center space-x-2">
					<i class="fas fa-play-circle"></i> <span>Learn More</span>
				</button>
			</div>
		</div>
	</section>

	<!-- FOOTER -->
	<footer class="bg-gray-800 text-white py-12">
		<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
			<div class="grid grid-cols-1 md:grid-cols-4 gap-8">
				<div>
					<div class="flex items-center space-x-2 mb-4">
						<div
							class="w-8 h-8 rounded-full bg-white flex items-center justify-center">
							<i class="fas fa-briefcase text-purple-700"></i>
						</div>
						<h3 class="text-2xl font-bold">JobPortal</h3>
					</div>
					<p class="text-gray-400 mb-4">Connecting talent with
						opportunity since 2020.</p>
					<div class="flex space-x-4">
						<a href="#"
							class="w-10 h-10 rounded-full bg-gray-700 flex items-center justify-center hover:bg-purple-600 transition">
							<i class="fab fa-facebook-f"></i>
						</a> <a href="#"
							class="w-10 h-10 rounded-full bg-gray-700 flex items-center justify-center hover:bg-purple-600 transition">
							<i class="fab fa-twitter"></i>
						</a> <a href="#"
							class="w-10 h-10 rounded-full bg-gray-700 flex items-center justify-center hover:bg-purple-600 transition">
							<i class="fab fa-linkedin-in"></i>
						</a> <a href="#"
							class="w-10 h-10 rounded-full bg-gray-700 flex items-center justify-center hover:bg-purple-600 transition">
							<i class="fab fa-instagram"></i>
						</a>
					</div>
				</div>
				<div>
					<h4 class="text-lg font-semibold mb-4">For Job Seekers</h4>
					<ul class="space-y-2 text-gray-400">
						<li><a href="jobs.html" class="hover:text-white transition">Browse
								Jobs</a></li>
						<li><a href="#" class="hover:text-white transition">Career
								Advice</a></li>
						<li><a href="#" class="hover:text-white transition">Resume
								Builder</a></li>
						<li><a href="#" class="hover:text-white transition">Job
								Alerts</a></li>
					</ul>
				</div>
				<div>
					<h4 class="text-lg font-semibold mb-4">For Employers</h4>
					<ul class="space-y-2 text-gray-400">
						<li><a href="#" class="hover:text-white transition">Post
								a Job</a></li>
						<li><a href="#" class="hover:text-white transition">Browse
								Candidates</a></li>
						<li><a href="#" class="hover:text-white transition">Pricing
								Plans</a></li>
						<li><a href="#" class="hover:text-white transition">Employer
								Resources</a></li>
					</ul>
				</div>
				<div>
					<h4 class="text-lg font-semibold mb-4">Company</h4>
					<ul class="space-y-2 text-gray-400">
						<li><a href="about.html" class="hover:text-white transition">About
								Us</a></li>
						<li><a href="#" class="hover:text-white transition">Careers</a></li>
						<li><a href="#" class="hover:text-white transition">Contact
								Us</a></li>
						<li><a href="#" class="hover:text-white transition">Blog</a></li>
					</ul>
				</div>
			</div>
			<div
				class="border-t border-gray-700 mt-8 pt-8 text-center text-gray-400">
				<p>
					© 2025 JobPortal. All rights reserved. | <a href="#"
						class="hover:text-white transition">Privacy Policy</a> | <a
						href="#" class="hover:text-white transition">Terms of Service</a>
				</p>
			</div>
		</div>
	</footer>

	<script>
    // Animation on scroll
    const observerOptions = {
      threshold: 0.1,
      rootMargin: '0px 0px -50px 0px'
    };

    const observer = new IntersectionObserver((entries) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          entry.target.classList.add('fade-in');
        }
      });
    }, observerOptions);

    document.querySelectorAll('section').forEach(section => {
      observer.observe(section);
    });

    // Interactive elements
    document.querySelectorAll('.company-card').forEach(card => {
      card.addEventListener('mouseenter', function() {
        this.style.transform = 'translateY(-5px)';
      });
      
      card.addEventListener('mouseleave', function() {
        this.style.transform = 'translateY(0)';
      });
    });

    // Bookmark functionality
    document.querySelectorAll('button:has(.fa-bookmark)').forEach(button => {
      button.addEventListener('click', function() {
        const icon = this.querySelector('i');
        if (icon.classList.contains('far')) {
          icon.classList.remove('far');
          icon.classList.add('fas', 'text-yellow-500');
          
          // Show success message
          const companyName = this.closest('.company-card').querySelector('h3').textContent;
          const successMsg = document.createElement('div');
          successMsg.className = 'fixed top-4 right-4 bg-green-500 text-white px-6 py-3 rounded-lg shadow-lg z-50 fade-in';
          successMsg.innerHTML = `<i class="fas fa-check-circle mr-2"></i> ${companyName} added to saved companies`;
          document.body.appendChild(successMsg);
          
          setTimeout(() => {
            successMsg.remove();
          }, 3000);
        } else {
          icon.classList.remove('fas', 'text-yellow-500');
          icon.classList.add('far');
        }
      });
    });

    // Filter functionality
    document.querySelectorAll('.filter-option input').forEach(checkbox => {
      checkbox.addEventListener('change', function() {
        // In a real app, this would filter the company listings
        console.log('Filter updated:', this.checked);
      });
    });

    // View Company button functionality
    document.querySelectorAll('button:contains("View Company")').forEach(button => {
      button.addEventListener('click', function() {
        const companyName = this.closest('.company-card').querySelector('h3').textContent;
        // In a real app, this would navigate to the company detail page
        alert(`Navigating to ${companyName} profile page...`);
      });
    });
    
    function openJob(jobId) {
    	window.location.replace("Compnauinfo.jsp?id=" + jobId, "_blank");
    }
/*     function goBack(e) {
        e.preventDefault();
        // If there is a previous history entry, go back.
        // history.length > 1 is a heuristic — adjust if your app modifies history heavily.
        if (window.history.length > 1) {
          window.history.back();
        } else {
          // fallback if no history -> send to homepage (change as needed)
          window.location.href = 'Home.jsp';
        }
      } */
  </script>
</body>
</html>