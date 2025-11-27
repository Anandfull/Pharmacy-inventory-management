<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="dao.CountryDAO"%>
<%@page import="java.sql.ResultSet"%>
<%@ page import="java.util.*"%>
<%@ page import="java.time.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Senior Frontend Developer | Tech Solutions Inc.</title>
<script src="https://cdn.tailwindcss.com"></script>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
	rel="stylesheet">
<script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: {
                            50: '#f0f9ff',
                            100: '#e0f2fe',
                            500: '#0ea5e9',
                            600: '#0284c7',
                            700: '#0369a1',
                        }
                    }
                }
            }
        }
    </script>
<style>
body {
	font-family: 'Inter', sans-serif;
}

.glass-card {
	background: rgba(255, 255, 255, 0.8);
	backdrop-filter: blur(10px);
	border: 1px solid rgba(255, 255, 255, 0.2);
}

.job-tag {
	transition: all 0.3s ease;
}

.job-tag:hover {
	transform: translateY(-2px);
}

.stat-card {
	transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.stat-card:hover {
	transform: translateY(-5px);
}

.fade-in {
	animation: fadeIn 0.6s ease-in-out;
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
.section-divider {
	height: 1px;
	background: linear-gradient(90deg, transparent, #e5e7eb, transparent);
}

.apply-pulse {
	animation: pulse 2s infinite;
}

@
keyframes pulse { 0% {
	box-shadow: 0 0 0 0 rgba(14, 165, 233, 0.4);
}
70












%
{
box-shadow












:












0












0












0












10px












rgba










(












14
,
165
,
233
,
0












)










;
}
100












%
{
box-shadow












:












0












0












0












0












rgba










(












14
,
165
,
233
,
0












)










;
}
}
</style>
</head>
<body class="bg-gray-50 min-h-screen">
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
					class="font-semibold text-primary-600 border-b-2 border-primary-600">Jobs</a>
				<a href="companies.html" class="hover:text-primary-600 transition">Companies</a>
				<a href="profile.html" class="hover:text-primary-600 transition">Profile</a>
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

	<div class="container mx-auto px-4 py-8 max-w-6xl">

		<!-- Job Header -->
		<div
			class="bg-white rounded-2xl shadow-sm p-8 mb-8 fade-in border border-gray-100">
			<div class="flex flex-col md:flex-row justify-between items-start">
				<div class="flex-1">


					<%
					//String compnayIdsrt = request.getParameter("compnayid");
					String jobidsrt = request.getParameter("id");

					int jobid = Integer.parseInt(jobidsrt);
					CountryDAO db = new CountryDAO();

					ResultSet jd = db.getjobByid(jobid);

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
					// Job data

					String postedByEmployer = null;
					String jobTitle = null;
					String jobDescription = null;
					String category = null;
					String type = null;
					String arrangement = null;
					String experienceLevel = null;
					int cityId = 0;
					double minSalary = 0;
					double maxSalary = 0;
					int minExperienceYears = 0;
					int maxExperienceYears = 0;
					String applicationDeadline = null;
					int vacanciesCount = 0;
					boolean isActive = false;
					int countryId = 0;
					int stateId = 0;
					int companyId = 0;
					String createdAtStr = null;

					while (jd.next()) {
						companyId = jd.getInt("company_id");
						postedByEmployer = jd.getString("posted_by_employer");
						jobTitle = jd.getString("job_title");
						jobDescription = jd.getString("job_description");
						category = jd.getString("category");
						type = jd.getString("type");
						arrangement = jd.getString("arrangement");
						experienceLevel = jd.getString("experience_level");
						cityId = jd.getInt("city_id");
						minSalary = jd.getDouble("min_salary");
						maxSalary = jd.getDouble("max_salary");
						minExperienceYears = jd.getInt("min_experience_years");
						maxExperienceYears = jd.getInt("max_experience_years");
						applicationDeadline = jd.getString("application_deadline");
						vacanciesCount = jd.getInt("vacancies_count");
						isActive = jd.getBoolean("is_active");
						countryId = jd.getInt("country_id");
						stateId = jd.getInt("state_id");
						createdAtStr = jd.getString("created_at");
					}

					String cityname = db.getCityNameById(cityId);
					ResultSet rs = db.getCompanyById(companyId);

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
					//post time
					// Parse original datetime string
					java.time.format.DateTimeFormatter formatter = java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
					java.time.LocalDateTime createdDate = java.time.LocalDateTime.parse(createdAtStr, formatter);

					// Time ago
					java.time.LocalDateTime now = java.time.LocalDateTime.now();
					java.time.Duration duration = java.time.Duration.between(createdDate, now);

					long hours = duration.toHours();
					long days = duration.toDays();

					String timeAgo = (hours < 24) ? hours + " hours ago" : days + " days ago";

					// Convert date to desired format: Dec/18/2025
					java.time.LocalDate dateOnly = createdDate.toLocalDate();
					java.time.format.DateTimeFormatter outFormat = java.time.format.DateTimeFormatter.ofPattern("MMM/dd/yyyy");

					String output = dateOnly.format(outFormat);
					%>
					<div class="flex items-center mb-4">
						<div class="bg-primary-50 rounded-xl p-3 mr-4">
							<i class="fas fa-laptop-code text-2xl text-primary-600"></i>
						</div>
						<div>
							<h1 class="text-3xl font-bold text-gray-800 mb-1"><%=jobTitle%></h1>
							<div class="flex items-center text-gray-600">
								<i class="fas fa-building mr-2"></i> <span class="text-lg"><%=companyName%></span>
								<span class="mx-3">•</span> <i
									class="fas fa-map-marker-alt mr-2"></i> <span><%=cityname%>,<%=arrangement%></span>
							</div>
						</div>
					</div>





					<div class="flex flex-wrap gap-3 mt-6">
						<span
							class="job-tag bg-primary-50 text-primary-700 px-4 py-2 rounded-full font-medium border border-primary-100">React.js</span>
						<span
							class="job-tag bg-primary-50 text-primary-700 px-4 py-2 rounded-full font-medium border border-primary-100">TypeScript</span>
						<span
							class="job-tag bg-yellow-50 text-yellow-700 px-4 py-2 rounded-full font-medium border border-yellow-100"><%=experienceLevel%></span>
						<span
							class="job-tag bg-green-50 text-green-700 px-4 py-2 rounded-full font-medium border border-green-100"><%=type%></span>
					</div>
				</div>

				<div class="mt-6 md:mt-0 md:ml-6">
					<div
						class="bg-gradient-to-br from-primary-50 to-blue-50 rounded-2xl p-6 shadow-sm border border-gray-100">
						<!-- Header Section -->
						<div class="text-center mb-6">
							<h3 class="text-sm font-medium text-gray-500 tracking-wide mb-2">ESTIMATED
								SALARY</h3>
							<p class="text-3xl font-bold text-gray-800"><%=minSalary%>
								-
								<%=maxSalary%></p>
							<p class="text-gray-500 mt-1">USD / year</p>
							<span
								class="inline-block bg-primary-100 text-primary-700 px-3 py-1 rounded-full text-xs font-medium mt-3">
								<%=type%>
							</span>
						</div>

						<!-- Details Section -->
						<div class="border-t border-gray-200 pt-4 space-y-3">
							<div
								class="flex items-center justify-between text-sm text-gray-600">
								<div class="flex items-center">
									<i class="far fa-clock w-4 mr-2"></i> <span><%=timeAgo%></span>
								</div>
								<div class="flex items-center">
									<i class="far fa-user w-4 mr-2"></i> <span>45 applicants
										NN</span>
								</div>
							</div>
							<div class="flex items-center text-sm text-gray-600">
								<i class="fas fa-map-marker-alt w-4 mr-2"></i> <span><%=cityname%>•<%=arrangement%>
								</span>
							</div>
						</div>

						<!-- Action Button -->
						<button onclick="opneapply()"
							class="w-full bg-primary-600 text-white hover:bg-primary-700 font-medium py-3 px-4 rounded-lg transition duration-200 mt-6 apply-pulse">
							Apply Now</button>
					</div>
				</div>
			</div>
		</div>

		<div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
			<!-- Main Content -->
			<div class="lg:col-span-2 space-y-8">
				<!-- Job Description Card -->
				<div
					class="bg-white rounded-2xl shadow-sm p-8 fade-in border border-gray-100">
					<h2 class="text-2xl font-bold text-gray-800 mb-6 flex items-center">
						<div class="bg-primary-50 p-2 rounded-lg mr-3">
							<i class="fas fa-file-alt text-primary-600"></i>
						</div>
						Job Description
					</h2>

					<p class="text-gray-700 leading-relaxed mb-6"><%=jobDescription.length() > 200 ? jobDescription.substring(0, 200) + "..." : jobDescription%></p>

					<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
						<div>
							<h3 class="text-xl font-semibold text-gray-800 mb-4">Responsibilities</h3>
							<ul class="space-y-3">
								<li class="flex items-start"><i
									class="fas fa-check-circle text-green-500 mt-1 mr-3"></i> <span
									class="text-gray-700">Develop new user-facing features
										using React.js</span></li>
								<li class="flex items-start"><i
									class="fas fa-check-circle text-green-500 mt-1 mr-3"></i> <span
									class="text-gray-700">Build reusable components and
										front-end libraries</span></li>
								<li class="flex items-start"><i
									class="fas fa-check-circle text-green-500 mt-1 mr-3"></i> <span
									class="text-gray-700">Translate designs into
										high-quality code</span></li>
								<li class="flex items-start"><i
									class="fas fa-check-circle text-green-500 mt-1 mr-3"></i> <span
									class="text-gray-700">Optimize components for maximum
										performance</span></li>
								<li class="flex items-start"><i
									class="fas fa-check-circle text-green-500 mt-1 mr-3"></i> <span
									class="text-gray-700">Collaborate with back-end
										developers and designers</span></li>
							</ul>
						</div>

						<div>
							<h3 class="text-xl font-semibold text-gray-800 mb-4">Requirements</h3>
							<ul class="space-y-3">
								<li class="flex items-start"><i
									class="fas fa-star text-yellow-500 mt-1 mr-3"></i> <span
									class="text-gray-700">5+ years of experience in frontend
										development</span></li>
								<li class="flex items-start"><i
									class="fas fa-star text-yellow-500 mt-1 mr-3"></i> <span
									class="text-gray-700">Strong proficiency in JavaScript
										and React.js</span></li>
								<li class="flex items-start"><i
									class="fas fa-star text-yellow-500 mt-1 mr-3"></i> <span
									class="text-gray-700">Experience with state management
										(Redux)</span></li>
								<li class="flex items-start"><i
									class="fas fa-star text-yellow-500 mt-1 mr-3"></i> <span
									class="text-gray-700">Knowledge of modern authorization
										mechanisms</span></li>
								<li class="flex items-start"><i
									class="fas fa-star text-yellow-500 mt-1 mr-3"></i> <span
									class="text-gray-700">Familiarity with code versioning
										tools (Git)</span></li>
							</ul>
						</div>
					</div>
				</div>

				<!-- Skills & Qualifications Card -->
				<div
					class="bg-white rounded-2xl shadow-sm p-8 fade-in border border-gray-100">
					<h2 class="text-2xl font-bold text-gray-800 mb-6 flex items-center">
						<div class="bg-purple-50 p-2 rounded-lg mr-3">
							<i class="fas fa-tools text-purple-600"></i>
						</div>
						Skills & Qualifications
					</h2>

					<div class="grid grid-cols-2 md:grid-cols-4 gap-4">
						<div
							class="bg-blue-50 rounded-xl p-4 text-center border border-blue-100">
							<i class="fas fa-code text-blue-500 text-xl mb-2"></i>
							<p class="font-medium text-gray-800">React.js</p>
							<div class="w-full bg-gray-200 rounded-full h-2 mt-2">
								<div class="bg-blue-500 h-2 rounded-full" style="width: 95%"></div>
							</div>
						</div>
						<div
							class="bg-green-50 rounded-xl p-4 text-center border border-green-100">
							<i class="fab fa-js-square text-green-500 text-xl mb-2"></i>
							<p class="font-medium text-gray-800">JavaScript</p>
							<div class="w-full bg-gray-200 rounded-full h-2 mt-2">
								<div class="bg-green-500 h-2 rounded-full" style="width: 90%"></div>
							</div>
						</div>
						<div
							class="bg-yellow-50 rounded-xl p-4 text-center border border-yellow-100">
							<i class="fab fa-html5 text-yellow-500 text-xl mb-2"></i>
							<p class="font-medium text-gray-800">HTML/CSS</p>
							<div class="w-full bg-gray-200 rounded-full h-2 mt-2">
								<div class="bg-yellow-500 h-2 rounded-full" style="width: 85%"></div>
							</div>
						</div>
						<div
							class="bg-red-50 rounded-xl p-4 text-center border border-red-100">
							<i class="fab fa-git-alt text-red-500 text-xl mb-2"></i>
							<p class="font-medium text-gray-800">Git</p>
							<div class="w-full bg-gray-200 rounded-full h-2 mt-2">
								<div class="bg-red-500 h-2 rounded-full" style="width: 80%"></div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<!-- Sidebar -->
			<div class="space-y-8">
				<!-- Quick Stats -->
				<div
					class="bg-white rounded-2xl shadow-sm p-6 fade-in border border-gray-100">
					<h3 class="text-xl font-bold text-gray-800 mb-4">Job Overview</h3>

					<div class="space-y-4">
						<div
							class="flex justify-between items-center py-3 border-b border-gray-100">
							<div class="flex items-center">
								<i class="fas fa-calendar-day text-blue-500 mr-3"></i> <span
									class="text-gray-600">Posted Date</span>
							</div>
							<span class="font-medium text-gray-800"><%=output%></span>
						</div>

						<div
							class="flex justify-between items-center py-3 border-b border-gray-100">
							<div class="flex items-center">
								<i class="fas fa-user-clock text-green-500 mr-3"></i> <span
									class="text-gray-600">Experience</span>
							</div>
							<span class="font-medium text-gray-800"><%=minExperienceYears%>-<%=maxExperienceYears%> Years</span>
						</div>

						<div
							class="flex justify-between items-center py-3 border-b border-gray-100">
							<div class="flex items-center">
								<i class="fas fa-users text-purple-500 mr-3"></i> <span
									class="text-gray-600">Vacancies</span>
							</div>
							<span class="font-medium text-gray-800"><%=vacanciesCount %></span>
						</div>

						<div
							class="flex justify-between items-center py-3 border-b border-gray-100">
							<div class="flex items-center">
								<i class="fas fa-briefcase text-orange-500 mr-3"></i> <span
									class="text-gray-600">Job Type</span>
							</div>
							<span class="font-medium text-gray-800"><%=type %></span>
						</div>

						<div class="flex justify-between items-center py-3">
							<div class="flex items-center">
								<i class="fas fa-map-marker-alt text-red-500 mr-3"></i> <span
									class="text-gray-600">Location</span>
							</div>
							<span class="font-medium text-gray-800"><%=arrangement%></span>
						</div>
					</div>
				</div>

				<!-- Application CTA -->
				<div
					class="bg-primary-50 rounded-2xl shadow-sm p-6 fade-in border border-primary-100">
					<h3    class="text-xl font-bold text-gray-800 mb-2">Ready to
						Apply?</h3>
					<p class="text-gray-600 mb-6">Submit your application now and
						join our team!</p>

					<button onclick="opneapply()"
						class="w-full bg-primary-600 text-white font-bold py-3 px-4 rounded-lg hover:bg-primary-700 transition-colors shadow-sm mb-3 flex items-center justify-center apply-pulse">
						<i class="fas fa-paper-plane mr-2"></i> Apply Now
					</button>

					<button id="saveJobBtn"
						class="w-full bg-white text-primary-600 border border-primary-200 font-medium py-3 px-4 rounded-lg hover:bg-primary-50 transition-colors flex items-center justify-center">
						<i class="far fa-bookmark mr-2"></i> Save Job
					</button>
				</div>

				<!-- Company Profile -->
				<div
					class="bg-white rounded-2xl shadow-sm p-6 fade-in border border-gray-100">
					<h3 class="text-xl font-bold text-gray-800 mb-4">Company
						Profile</h3>

					<div class="flex items-center mb-4">
						<div class="bg-primary-50 rounded-xl p-3 mr-4">
							<i class="fas fa-building text-primary-600 text-2xl"></i>
						</div>
						<div>
							<h4 class="font-bold text-gray-800 text-lg"><%=companyName %></h4>
							<p class="text-gray-600"><%=category %>• <%=employeeCount %>+ Employees</p>
						</div>
					</div>

					<p class="text-gray-700 text-sm mb-4"><%=companyDescription%></p>

					<div class="flex items-center text-sm text-gray-600 mb-2">
						<i class="fas fa-globe-americas mr-2"></i> <span><%=websiteUrl%></span>
					</div>

					<div class="flex items-center text-sm text-gray-600">
						<i class="fas fa-calendar-alt mr-2"></i> <span><%=foundedYear %></span>
					</div>

					<button
						class="w-full mt-4 bg-gray-100 text-gray-700 font-medium py-2 px-4 rounded-lg hover:bg-gray-200 transition-colors">
						View Company Profile</button>
				</div>
			</div>
		</div>

		<!-- Additional Info Section -->
		<div class="mt-8 grid grid-cols-1 md:grid-cols-3 gap-6">
			<div
				class="stat-card bg-white rounded-2xl shadow-sm p-6 text-center border border-gray-100">
				<div
					class="bg-blue-50 w-12 h-12 rounded-lg flex items-center justify-center mx-auto mb-4">
					<i class="fas fa-eye text-blue-500 text-xl"></i>
				</div>
				<h3 class="text-lg font-bold text-gray-800">Job Views</h3>
				<p class="text-3xl font-bold text-blue-500 mt-2">1,247</p>
			</div>

			<div
				class="stat-card bg-white rounded-2xl shadow-sm p-6 text-center border border-gray-100">
				<div
					class="bg-green-50 w-12 h-12 rounded-lg flex items-center justify-center mx-auto mb-4">
					<i class="fas fa-user-check text-green-500 text-xl"></i>
				</div>
				<h3 class="text-lg font-bold text-gray-800">Applicants</h3>
				<p class="text-3xl font-bold text-green-500 mt-2">45</p>
			</div>

			<div
				class="stat-card bg-white rounded-2xl shadow-sm p-6 text-center border border-gray-100">
				<div
					class="bg-purple-50 w-12 h-12 rounded-lg flex items-center justify-center mx-auto mb-4">
					<i class="fas fa-share-alt text-purple-500 text-xl"></i>
				</div>
				<h3 class="text-lg font-bold text-gray-800">Shares</h3>
				<p class="text-3xl font-bold text-purple-500 mt-2">32</p>
			</div>
		</div>
	</div>

	<!-- Footer -->
	<footer
		class="bg-gray-50 text-gray-700 mt-16 py-12 border-t border-gray-200">
		<div class="container mx-auto px-4">
			<div class="grid grid-cols-1 md:grid-cols-4 gap-8">
				<div>
					<h3 class="text-xl font-bold text-gray-800 mb-4">JobPortal</h3>
					<p class="text-gray-600">Connecting talent with opportunity
						since 2015.</p>
				</div>
				<div>
					<h4 class="font-semibold text-gray-800 mb-4">For Job Seekers</h4>
					<ul class="space-y-2 text-gray-600">
						<li><a href="#"
							class="hover:text-primary-600 transition-colors">Browse Jobs</a></li>
						<li><a href="#"
							class="hover:text-primary-600 transition-colors">Career
								Advice</a></li>
						<li><a href="#"
							class="hover:text-primary-600 transition-colors">Create
								Resume</a></li>
					</ul>
				</div>
				<div>
					<h4 class="font-semibold text-gray-800 mb-4">For Employers</h4>
					<ul class="space-y-2 text-gray-600">
						<li><a href="#"
							class="hover:text-primary-600 transition-colors">Post a Job</a></li>
						<li><a href="#"
							class="hover:text-primary-600 transition-colors">Browse
								Candidates</a></li>
						<li><a href="#"
							class="hover:text-primary-600 transition-colors">Pricing
								Plans</a></li>
					</ul>
				</div>
				<div>
					<h4 class="font-semibold text-gray-800 mb-4">Contact Us</h4>
					<ul class="space-y-2 text-gray-600">
						<li><i class="fas fa-envelope mr-2"></i>
							contact@jobportal.com</li>
						<li><i class="fas fa-phone mr-2"></i> +1 (555) 123-4567</li>
						<li class="flex space-x-4 mt-4"><a href="#"
							class="text-gray-600 hover:text-primary-600"><i
								class="fab fa-linkedin"></i></a> <a href="#"
							class="text-gray-600 hover:text-primary-600"><i
								class="fab fa-twitter"></i></a> <a href="#"
							class="text-gray-600 hover:text-primary-600"><i
								class="fab fa-facebook"></i></a></li>
					</ul>
				</div>
			</div>
			<div
				class="border-t border-gray-200 mt-8 pt-8 text-center text-gray-500">
				<p>&copy; 2023 JobPortal. All rights reserved.</p>
			</div>
		</div>
	</footer>

	<script>
        document.addEventListener('DOMContentLoaded', function() {
            // Save Job functionality
            const saveJobBtn = document.getElementById('saveJobBtn');
            if (saveJobBtn) {
                saveJobBtn.addEventListener('click', function() {
                    const icon = this.querySelector('i');
                    if (icon.classList.contains('far')) {
                        icon.classList.remove('far');
                        icon.classList.add('fas');
                        this.innerHTML = '<i class="fas fa-bookmark mr-2"></i> Saved';
                        this.classList.remove('bg-white', 'text-primary-600', 'border-primary-200');
                        this.classList.add('bg-primary-100', 'text-primary-700', 'border-primary-300');
                        showNotification('Job saved to your bookmarks');
                    } else {
                        icon.classList.remove('fas');
                        icon.classList.add('far');
                        this.innerHTML = '<i class="far fa-bookmark mr-2"></i> Save Job';
                        this.classList.remove('bg-primary-100', 'text-primary-700', 'border-primary-300');
                        this.classList.add('bg-white', 'text-primary-600', 'border-primary-200');
                        showNotification('Job removed from bookmarks');
                    }
                });
            }
            
            // Apply Now button functionality
            const applyButtons = document.querySelectorAll('button:contains("Apply Now")');
            applyButtons.forEach(button => {
                button.addEventListener('click', function() {
                    showNotification('Redirecting to application form...');
                    // In a real application, redirect to application page
                });
            });
            
            // Notification function
            function showNotification(message) {
                // Create notification element
                const notification = document.createElement('div');
                notification.className = 'fixed top-4 right-4 bg-green-500 text-white px-6 py-3 rounded-lg shadow-lg z-50 transform translate-x-full transition-transform duration-300';
                notification.textContent = message;
                
                // Add to page
                document.body.appendChild(notification);
                
                // Animate in
                setTimeout(() => {
                    notification.classList.remove('translate-x-full');
                }, 100);
                
                // Remove after 3 seconds
                setTimeout(() => {
                    notification.classList.add('translate-x-full');
                    setTimeout(() => {
                        document.body.removeChild(notification);
                    }, 300);
                }, 3000);
            }
            
            // Add fade-in animation to elements as they come into view
            const observerOptions = {
                threshold: 0.1,
                rootMargin: '0px 0px -50px 0px'
            };
            
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.classList.add('fade-in');
                        observer.unobserve(entry.target);
                    }
                });
            }, observerOptions);
            
            // Observe all sections
            document.querySelectorAll('.fade-in').forEach((section) => {
                observer.observe(section);
            });
        });
        function opneapply() {
            window.location.replace("Jobragister.jsp");
        }
    </script>
</body>
</html>