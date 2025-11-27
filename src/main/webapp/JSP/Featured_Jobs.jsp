<%@page import="dao.CountryDAO"%>
<%@page import="java.sql.ResultSet"%>
<%@ page import="java.util.*"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%@page import="dao.JobDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Find Jobs - JobPortal</title>
<script src="https://cdn.tailwindcss.com"></script>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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
	transform: translateY(-3px);
	box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px
		rgba(0, 0, 0, 0.04);
}

.job-type-badge {
	font-size: 0.75rem;
	padding: 0.25rem 0.75rem;
	border-radius: 9999px;
}

.filter-option:hover {
	background-color: #f8fafc;
}

.salary-range {
	-webkit-appearance: none;
	width: 100%;
	height: 6px;
	border-radius: 5px;
	background: #e2e8f0;
	outline: none;
}

.salary-range::-webkit-slider-thumb {
	-webkit-appearance: none;
	appearance: none;
	width: 20px;
	height: 20px;
	border-radius: 50%;
	background: #7c3aed;
	cursor: pointer;
}
</style>
</head>
<body class="bg-gray-50 text-gray-800 font-sans">
	<%
	JobDAO md = new JobDAO();

	int totaljob = md.getTotalJob();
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
					class="font-semibold text-primary-600 border-b-2 border-primary-600">Jobs</a>
				<a href="companies.jsp" class="hover:text-primary-600 transition">Companies</a>
				<a href="profileuse.jsp" class="hover:text-primary-600 transition">Profile</a>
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
							href="profileuser.jsp"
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

	<!-- BREADCRUMB -->


	<!-- HERO SEARCH SECTION -->
	<section class="hero-gradient text-white py-12">
		<div class="max-w-7xl mx-auto px-6">
			<div class="text-center mb-8">
				<h1 class="text-4xl md:text-5xl font-bold mb-4">Find Your Dream
					Job</h1>
				<p class="text-xl max-w-2xl mx-auto">Discover thousands of job
					opportunities from top companies</p>
			</div>

			<!-- SEARCH BAR -->
			<div class="bg-white rounded-2xl shadow-2xl p-6 max-w-4xl mx-auto">
				<div class="grid grid-cols-1 md:grid-cols-5 gap-4">
					<div class="md:col-span-2">
						<div
							class="flex items-center space-x-3 p-3 rounded-lg border border-gray-300 focus-within:border-purple-500 focus-within:ring-2 focus-within:ring-purple-200">
							<i class="fas fa-search text-gray-400"></i> <input type="text"
								placeholder="Job title, skills, or company"
								class="flex-1 outline-none text-gray-700 placeholder-gray-500">
						</div>
					</div>
					<div>
						<div
							class="flex items-center space-x-3 p-3 rounded-lg border border-gray-300 focus-within:border-purple-500 focus-within:ring-2 focus-within:ring-purple-200">
							<i class="fas fa-map-marker-alt text-gray-400"></i> <input
								type="text" placeholder="Location"
								class="flex-1 outline-none text-gray-700 placeholder-gray-500">
						</div>
					</div>
					<div>
						<select
							class="w-full p-3 rounded-lg border border-gray-300 focus:border-purple-500 focus:ring-2 focus:ring-purple-200 text-gray-700">
							<option value="">Job Type</option>
							<option value="full-time">Full Time</option>
							<option value="part-time">Part Time</option>
							<option value="contract">Contract</option>
							<option value="internship">Internship</option>
							<option value="remote">Remote</option>
						</select>
					</div>
					<div>
						<button
							class="w-full bg-gradient-to-r from-purple-600 to-indigo-600 text-white py-3 px-4 rounded-lg font-semibold hover:opacity-90 transition shadow-md">
							Search Jobs</button>
					</div>
				</div>

				<!-- QUICK FILTERS -->
				<div class="flex flex-wrap gap-3 mt-6">
					<span class="text-gray-700 text-sm font-medium">Popular:</span>
					<button
						class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm hover:bg-gray-200 transition">Software
						Engineer</button>
					<button
						class="bg-gray-100 text-gray-700 px-3 java.timepy-1 rounded-full text-sm hover:bg-gray-200 transition">Remote</button>
					<button
						class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm hover:bg-gray-200 transition">Marketing</button>
					<button
						class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm hover:bg-gray-200 transition">Entry
						Level</button>
					<button
						class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm hover:bg-gray-200 transition">Data
						Science</button>
				</div>
			</div>
		</div>
	</section>

	<!-- MAIN CONTENT -->
	<main class="max-w-7xl mx-auto px-6 py-8">
		<div class="flex flex-col lg:flex-row gap-8">

			<!-- FILTERS SIDEBAR -->
			<div class="lg:w-1/4">
				<div class="bg-white rounded-xl shadow-sm p-6 sticky top-24">
					<div class="flex justify-between items-center mb-6">
						<h3 class="text-lg font-semibold text-gray-800">Filters</h3>
						<button class="text-sm text-purple-600 hover:text-purple-800">Clear
							All</button>
					</div>

					<!-- Job Type Filter -->
					<div class="mb-6">
						<h4 class="font-medium text-gray-700 mb-3">Job Type</h4>
						<div class="space-y-2">
							<label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Full Time</span> <span
								class="ml-auto text-gray-500 text-sm">2</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Part Time</span> <span
								class="ml-auto text-gray-500 text-sm">432</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500" checked>
								<span class="ml-3 text-gray-700">Remote</span> <span
								class="ml-auto text-gray-500 text-sm">876</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Contract</span> <span
								class="ml-auto text-gray-500 text-sm">321</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Internship</span> <span
								class="ml-auto text-gray-500 text-sm">198</span>
							</label>
						</div>
					</div>

					<!-- Experience Level Filter -->
					<div class="mb-6">
						<h4 class="font-medium text-gray-700 mb-3">Experience Level</h4>
						<div class="space-y-2">
							<label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Entry Level</span> <span
								class="ml-auto text-gray-500 text-sm">543</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500" checked>
								<span class="ml-3 text-gray-700">Mid Level</span> <span
								class="ml-auto text-gray-500 text-sm">765</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Senior Level</span> <span
								class="ml-auto text-gray-500 text-sm">432</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Executive</span> <span
								class="ml-auto text-gray-500 text-sm">87</span>
							</label>
						</div>
					</div>

					<!-- Salary Range Filter -->
					<div class="mb-6">
						<h4 class="font-medium text-gray-700 mb-3">Salary Range</h4>
						<div class="space-y-4">
							<div>
								<input type="range" min="0" max="200000" value="80000"
									step="10000" class="salary-range">
								<div class="flex justify-between text-sm text-gray-500 mt-2">
									<span>$0</span> <span>$100k</span> <span>$200k+</span>
								</div>
							</div>
							<div class="text-center">
								<span
									class="bg-purple-100 text-purple-800 px-3 py-1 rounded-full text-sm">$80,000+</span>
							</div>
						</div>
					</div>

					<!-- Company Filter -->
					<div class="mb-6">
						<h4 class="font-medium text-gray-700 mb-3">Company</h4>




						<div class="space-y-2 max-h-48 overflow-y-auto pr-2">
							<%
							String countyName = null;
							int countryid = 0;
							int count = 0;
							CountryDAO cd = new CountryDAO();

							ResultSet rp = cd.getAllCompanies();
							while (rp.next()) {
								countyName = rp.getString("company_name");
								countryid = rp.getInt("company_id");
								count++;
							%>

							<label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer <%=count%>">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500 industry-checkbox""<%=countryid%>">
								<span class="ml-3 text-gray-700 text-sm"><%=countyName%></span>
								<span class="ml-auto text-gray-500 text-xs"><%=count%></span>
							</label>

							<%
							}
							%>
						</div>



					</div>







					<!-- 		<div class="mb-6">
						<h4 class="font-medium text-gray-700 mb-3">Company</h4>
						<div class="space-y-2">
							<label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">TechCorp</span> <span
								class="ml-auto text-gray-500 text-sm">43</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">InnovateSoft</span> <span
								class="ml-auto text-gray-500 text-sm">28</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">DataSystems</span> <span
								class="ml-auto text-gray-500 text-sm">19</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="checkbox"
								class="rounded text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">WebSolutions</span> <span
								class="ml-auto text-gray-500 text-sm">32</span>
							</label>
						</div>
					</div> -->

					<!-- Posted Date Filter -->
					<div>
						<h4 class="font-medium text-gray-700 mb-3">Date Posted</h4>
						<div class="space-y-2">
							<label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="radio" name="datePosted"
								class="text-purple-600 focus:ring-purple-500" checked> <span
								class="ml-3 text-gray-700">Last 24 hours</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="radio" name="datePosted"
								class="text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Last 3 days</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="radio" name="datePosted"
								class="text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Last week</span>
							</label> <label
								class="flex items-center filter-option p-2 rounded-lg cursor-pointer">
								<input type="radio" name="datePosted"
								class="text-purple-600 focus:ring-purple-500"> <span
								class="ml-3 text-gray-700">Last month</span>
							</label>
						</div>
					</div>
				</div>
			</div>

			<!-- JOB LISTINGS -->
			<div class="lg:w-3/4">
				<div
					class="flex flex-col sm:flex-row justify-between items-start sm:items-center mb-6 gap-4">
					<div>
						<h2 class="text-2xl font-bold text-gray-800"><%=totaljob%>
							Jobs Found
						</h2>
						<p class="text-gray-600">Based on your preferences and filters</p>
					</div>
					<div class="flex items-center space-x-4">
						<div class="flex items-center space-x-2">
							<span class="text-gray-700 text-sm">Sort by:</span> <select
								class="border border-gray-300 rounded-lg px-3 py-2 text-sm focus:border-purple-500 focus:ring-2 focus:ring-purple-200">
								<option>Most Relevant</option>
								<option>Newest</option>
								<option>Highest Salary</option>
								<option>Most Applied</option>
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

				<!-- JOB CARDS -->
				<div class="space-y-6">

					<%
					try {
						JobDAO db = new JobDAO();

						ResultSet rs = db.getallJobs();

						while (rs.next()) {
							int jobId = rs.getInt("job_id");
							String jobTitle = rs.getString("job_title");
							String jobDescription = rs.getString("job_description");
							String jobLocation = rs.getString("city_id");
							String jobJobType = rs.getString("type");
							String jobWorkType = rs.getString("type");
							double salaryMin = rs.getDouble("min_salary");
							double salaryMax = rs.getDouble("max_salary");
							String createdAtStr = rs.getString("created_at");
							String companyname = rs.getString("company_id");
							String arrangement = rs.getString("arrangement");
							int city_id = Integer.parseInt(jobLocation);
							int companyid = Integer.parseInt(companyname);

						
							String cityname = cd.getCityNameById(city_id);
							String companyName = cd.getCompnayNameById(companyid);
							ResultSet us = cd.getCompanyById(companyid);

							String companyWebsite = null;
							java.time.format.DateTimeFormatter formatter = java.time.format.DateTimeFormatter
							.ofPattern("yyyy-MM-dd HH:mm:ss");
							java.time.LocalDateTime createdDate = java.time.LocalDateTime.parse(createdAtStr, formatter);

							// Current time
							java.time.LocalDateTime now = java.time.LocalDateTime.now();

							// Difference
							java.time.Duration duration = java.time.Duration.between(createdDate, now);
							long hours = duration.toHours();
							long days = duration.toDays();

							String timeAgo = "";

							if (hours < 24) {
						timeAgo = hours + " hours ago";
							} else {
						timeAgo = days + " days ago";
							}

							if (us.next()) {
						companyWebsite = us.getString("company_logo_url");
							}
							//String domain = companyWebsite.replace("https://", "").replace("http://", "").replace("www.", "");

							// Prevent null pointer
							if (companyName == null)
						companyName = "NA";

							// Company initials (handles short names)
							String companyInitials = companyName.length() >= 2
							? companyName.substring(0, 2).toUpperCase()
							: companyName.toUpperCase();

							// Badge colors
							String jobTypeBadgeClass = "bg-green-100 text-green-800";
							String workTypeBadgeClass = "bg-blue-100 text-blue-800";

							if ("hybrid".equals(jobWorkType)) {
						workTypeBadgeClass = "bg-yellow-100 text-yellow-800";
							} else if ("on_site".equals(jobWorkType)) {
						workTypeBadgeClass = "bg-gray-100 text-gray-800";
							}
					%>

					<!-- Job Card -->
					<div onclick="openJob(<%=jobId%>)"
						class="bg-white rounded-xl shadow-sm p-6 card-hover border-l-4 border-purple-500">
						<div class="flex flex-col lg:flex-row lg:items-start gap-4">

							<!-- Company Logo -->
							<div
								class="w-16 h-16 bg-gradient-to-r from-purple-400 to-purple-600 rounded-lg flex items-center justify-center text-white text-xl font-bold">
								<%=companyInitials%>
							</div>

							<div class="flex-1">
								<div
									class="flex flex-col lg:flex-row lg:items-start lg:justify-between gap-2">
									<div>
										<h3
											class="text-xl font-semibold text-gray-800 hover:text-purple-600 cursor-pointer">
											<%=jobTitle%>
										</h3>
										<p class="text-gray-600 mt-1">
											<%=companyName%>
											•
											<%=cityname%>
											•
											<%=jobWorkType.replace("_", " ")%>
										</p>
									</div>

									<div class="flex items-center space-x-2">
										<span class="job-type-badge <%=jobTypeBadgeClass%>"> <%=jobJobType.replace("_", " ")%>
										</span> <span class="job-type-badge <%=workTypeBadgeClass%>">
											<%=arrangement.replace("_", " ")%>
										</span>
									</div>
								</div>

								<p class="text-gray-700 mt-3">
									<%=jobDescription.length() > 200 ? jobDescription.substring(0, 200) + "..." : jobDescription%>
								</p>

								<div class="flex flex-wrap gap-2 mt-4">
									<span
										class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm">Skills</span>
									<span
										class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm">Required</span>
									<span
										class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm">Required</span>
									<span
										class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm">Required</span>
								</div>

								<div
									class="flex flex-col sm:flex-row sm:items-center justify-between mt-4 gap-2">
									<div class="flex items-center space-x-4 text-sm text-gray-600">
										<span><i class="fas fa-clock mr-1"></i> Posted <%=timeAgo%></span>


										<span><i class="fas fa-dollar-sign mr-1"></i> <%
 if (salaryMin > 0 && salaryMax > 0) {
 %> $<%=salaryMin%> - $<%=salaryMax%> <%
 } else {
 %> Salary negotiable <%
 }
 %> </span> <span class="text-green-600 font-medium"><i
											class="fas fa-bolt mr-1"></i> Easy Apply</span> <span><i
											class="fas fa-users mr-1"></i> 36 applicants</span>
									</div>

									<div class="flex space-x-2">
										<button
											class="p-2 border border-gray-300 rounded-lg text-gray-600 hover:bg-gray-50">
											<i class="far fa-bookmark"></i>
										</button>

										<form action="apply.jsp" method="post" class="inline">
											<input type="hidden" name="jobId" value="<%=jobId%>">
											<button type="submit"
												class="bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition font-semibold">
												Apply Now</button>
										</form>
									</div>
								</div>
							</div>

						</div>
					</div>

					<%
					} // END while
					} catch (Exception e) {
					out.println("<div class='bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded'>Error: " + e.getMessage()
							+ "</div>");
					e.printStackTrace();
					}
					%>

				</div>








				<!-- Job Card 1 -->


				<!-- PAGINATION -->
				<div class="flex justify-center mt-12">
					<nav class="flex items-center space-x-2">
						<button
							class="p-2 border border-gray-300 rounded-lg text-gray-600 hover:bg-gray-50">
							<i class="fas fa-chevron-left"></i>
						</button>
						<button
							class="w-10 h-10 bg-purple-600 text-white rounded-lg font-semibold">1</button>
						<button
							class="w-10 h-10 border border-gray-300 rounded-lg text-gray-700 hover:bg-gray-50">2</button>
						<button
							class="w-10 h-10 border border-gray-300 rounded-lg text-gray-700 hover:bg-gray-50">3</button>
						<span class="text-gray-500">...</span>
						<button
							class="w-10 h-10 border border-gray-300 rounded-lg text-gray-700 hover:bg-gray-50">8</button>
						<button
							class="p-2 border border-gray-300 rounded-lg text-gray-600 hover:bg-gray-50">
							<i class="fas fa-chevron-right"></i>
						</button>
					</nav>
				</div>
			</div>
		</div>
	</main>

	<!-- JOB ALERT CTA -->
	<section
		class="bg-gradient-to-r from-purple-50 to-indigo-50 py-12 mt-12">
		<div class="max-w-7xl mx-auto px-6 text-center">
			<h2 class="text-3xl font-bold text-gray-800 mb-4">Get Job Alerts</h2>
			<p class="text-gray-600 max-w-2xl mx-auto mb-6">Never miss an
				opportunity! Get notified when jobs matching your criteria are
				posted.</p>
			<div class="max-w-md mx-auto flex gap-3">
				<input type="email" placeholder="Enter your email"
					class="flex-1 px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:border-purple-500">
				<button
					class="bg-purple-600 text-white px-6 py-3 rounded-lg font-semibold hover:bg-purple-700 transition">
					Subscribe</button>
			</div>
		</div>
	</section>

	<!-- FOOTER -->
	<footer
		class="bg-gradient-to-r from-purple-700 via-indigo-600 to-blue-500 text-white py-12">
		<div class="max-w-7xl mx-auto px-6">
			<div class="grid grid-cols-1 md:grid-cols-4 gap-8">
				<div>
					<div class="flex items-center space-x-2 mb-4">
						<div
							class="w-8 h-8 rounded-full bg-white flex items-center justify-center">
							<i class="fas fa-briefcase text-purple-700"></i>
						</div>
						<h3 class="text-2xl font-bold">JobPortal</h3>
					</div>
					<p class="text-gray-200">Connecting talent with opportunity
						since 2020.</p>
					<div class="flex space-x-4 mt-4">
						<a href="#"
							class="w-10 h-10 rounded-full bg-white bg-opacity-10 flex items-center justify-center hover:bg-opacity-20 transition">
							<i class="fab fa-facebook-f"></i>
						</a> <a href="#"
							class="w-10 h-10 rounded-full bg-white bg-opacity-10 flex items-center justify-center hover:bg-opacity-20 transition">
							<i class="fab fa-twitter"></i>
						</a> <a href="#"
							class="w-10 h-10 rounded-full bg-white bg-opacity-10 flex items-center justify-center hover:bg-opacity-20 transition">
							<i class="fab fa-linkedin-in"></i>
						</a> <a href="#"
							class="w-10 h-10 rounded-full bg-white bg-opacity-10 flex items-center justify-center hover:bg-opacity-20 transition">
							<i class="fab fa-instagram"></i>
						</a>
					</div>
				</div>
				<div>
					<h4 class="text-lg font-semibold mb-4">For Job Seekers</h4>
					<ul class="space-y-2 text-gray-200">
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
					<ul class="space-y-2 text-gray-200">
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
					<ul class="space-y-2 text-gray-200">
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
				class="border-t border-gray-400 mt-8 pt-8 text-center text-gray-300">
				<p>
					© 2025 JobPortal. All rights reserved. | <a href="#"
						class="hover:text-white transition">Privacy Policy</a> | <a
						href="#" class="hover:text-white transition">Terms of Service</a>
				</p>
			</div>
		</div>
	</footer>

	<script>
    // Filter functionality
    document.querySelectorAll('.filter-option input').forEach(checkbox => {
      checkbox.addEventListener('change', function() {
        // In a real app, this would filter the job listings
        console.log('Filter updated:', this.checked);
      });
    });
    
    // Salary range slider
    const salarySlider = document.querySelector('.salary-range');
    const salaryValue = document.querySelector('.salary-range + div + div span');
    
    salarySlider.addEventListener('input', function() {
      const value = parseInt(this.value).toLocaleString();
      salaryValue.textContent = `$${value}+`;
    });
    
    // Bookmark functionality
    document.querySelectorAll('button:has(.fa-bookmark)').forEach(button => {
      button.addEventListener('click', function() {
        const icon = this.querySelector('i');
        if (icon.classList.contains('far')) {
          icon.classList.remove('far');
          icon.classList.add('fas', 'text-yellow-500');
        } else {
          icon.classList.remove('fas', 'text-yellow-500');
          icon.classList.add('far');
        }
      });
    });
    
    // Apply button functionality
    document.querySelectorAll('button:contains("Apply Now")').forEach(button => {
      button.addEventListener('click', function() {
        const jobTitle = this.closest('.bg-white').querySelector('h3').textContent;
        alert(`Application process for "${jobTitle}" would start here!`);
      });
    });
    
    // opne new page of show all data
    
function openJob(jobId) {
	window.location.replace("Jod_detial.jsp?id=" + jobId, "_blank");
}

    
    
  </script>

</body>
</html>