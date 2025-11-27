<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="dao.*"%>
<%@page import="java.sql.ResultSet"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add New Job</title>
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
                            500: '#3b82f6',
                            600: '#2563eb',
                            700: '#1d4ed8',
                        }
                    }
                }
            }
        }
    </script>
<style>
.fade-in {
	animation: fadeIn 0.5s ease-in-out;
}

@
keyframes fadeIn {from { opacity:0;
	transform: translateY(10px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
.step-indicator {
	transition: all 0.3s ease;
}

.step-indicator.active {
	background-color: #3b82f6;
	color: white;
}

.hidden {
	display: none !important;
}

.skill-tag {
	transition: all 0.3s ease;
}

.skill-tag:hover {
	transform: scale(1.05);
}
</style>
</head>
<body class="bg-gray-50 min-h-screen">
	<div class="container mx-auto px-4 py-8 max-w-6xl">
		<!-- Header -->
		<header
			class="bg-gradient-to-r from-blue-800 to-indigo-900 text-white rounded-t-2xl shadow-lg mb-8 overflow-hidden">
			<div class="px-8 py-6">
				<h1 class="text-3xl font-bold mb-2 flex items-center">
					<i class="fas fa-briefcase mr-3"></i> Add New Job Posting
				</h1>
				<p class="text-blue-100">Fill in the details below to create a
					new job listing</p>
			</div>
		</header>

		<!-- Multi-step Form Progress -->
		<div class="bg-white rounded-lg shadow-md p-6 mb-8 fade-in">
			<div class="flex justify-between items-center mb-2">
				<div
					class="step-indicator flex items-center justify-center w-10 h-10 rounded-full bg-blue-500 text-white font-bold active">1</div>
				<div class="h-1 flex-1 mx-2 bg-blue-500"></div>
				<div
					class="step-indicator flex items-center justify-center w-10 h-10 rounded-full bg-gray-300 text-gray-600 font-bold">2</div>
				<div class="h-1 flex-1 mx-2 bg-gray-300"></div>
				<div
					class="step-indicator flex items-center justify-center w-10 h-10 rounded-full bg-gray-300 text-gray-600 font-bold">3</div>
				<div class="h-1 flex-1 mx-2 bg-gray-300"></div>
				<div
					class="step-indicator flex items-center justify-center w-10 h-10 rounded-full bg-gray-300 text-gray-600 font-bold">4</div>
				<div class="h-1 flex-1 mx-2 bg-gray-300"></div>
				<div
					class="step-indicator flex items-center justify-center w-10 h-10 rounded-full bg-gray-300 text-gray-600 font-bold">5</div>
			</div>
			<div class="flex justify-between text-sm text-gray-600 px-2">
				<span class="font-medium text-blue-600">Basic Info</span> <span>Job
					Details</span> <span>Skills</span> <span>Location & Salary</span> <span>Application</span>
			</div>
		</div>

		<div class="bg-white rounded-lg shadow-lg overflow-hidden fade-in">
			<form action="job_appli_save.jsp" method="post" id="jobForm">
				<!-- Step 1: Basic Information -->
				<div class="form-step active" id="step1">
					<div class="px-8 py-6 border-b border-gray-200">
						<h2 class="text-xl font-bold text-gray-800 flex items-center">
							<i class="fas fa-info-circle text-blue-500 mr-2"></i> Basic
							Information
						</h2>
						<p class="text-gray-600 mt-1">Provide the fundamental details
							about the job</p>
					</div>

					<div class="p-8 space-y-6">
						<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
							<div>
								<label for="companyId"
									class="block text-sm font-medium text-gray-700 mb-1">
									Company <span class="text-red-500">*</span>
								</label>
								<div class="relative">
									<select id="companyId" name="companyId" required
										class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors appearance-none bg-white">
										<option value="">Select Company</option>
										<%
										CompanyDAO dc = new CompanyDAO();
										ResultSet rp = dc.getAllCompanies();
										while (rp.next()) {
										%>
										<option value="<%=rp.getInt("company_id")%>">
											<%=rp.getString("company_name")%>
										</option>
										<%
										}
										%>
									</select>
									<div
										class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-2 text-gray-700">
										<i class="fas fa-chevron-down"></i>
									</div>
								</div>
							</div>

							<div>
								<label for="postByEmployer"
									class="block text-sm font-medium text-gray-700 mb-1">
									Posted By <span class="text-red-500">*</span>
								</label> <input type="text" id="postByEmployer" name="postByEmployer"
									required
									class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors"
									placeholder="Enter employer name">
							</div>
						</div>

						<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
							<div>
								<label for="jobTitle"
									class="block text-sm font-medium text-gray-700 mb-1">
									Job Title <span class="text-red-500">*</span>
								</label> <input type="text" id="jobTitle" name="jobTitle" required
									class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors"
									placeholder="Enter job title">
							</div>

							<div>
								<label for="category"
									class="block text-sm font-medium text-gray-700 mb-1">
									Category <span class="text-red-500">*</span>
								</label>
								<div class="relative">
									<select id="category" name="category" required
										class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors appearance-none bg-white">
										<option value="">Select Category</option>
										<option value="technology">Technology</option>
										<option value="marketing">Marketing</option>
										<option value="sales">Sales</option>
										<option value="finance">Finance</option>
										<option value="hr">Human Resources</option>
										<option value="operations">Operations</option>
										<option value="design">Design</option>
									</select>
									<div
										class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-2 text-gray-700">
										<i class="fas fa-chevron-down"></i>
									</div>
								</div>
							</div>
						</div>

						<div>
							<label for="jobDescription"
								class="block text-sm font-medium text-gray-700 mb-1">
								Job Description <span class="text-red-500">*</span>
							</label>
							<textarea id="jobDescription" name="jobDescription" required
								class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors h-40"
								placeholder="Provide a detailed description of the job responsibilities and requirements"></textarea>
							<div class="flex justify-between text-xs text-gray-500 mt-1">
								<span>Minimum 100 characters</span> <span id="charCount">0
									characters</span>
							</div>
						</div>
					</div>

					<div
						class="flex justify-end px-8 py-6 bg-gray-50 border-t border-gray-200">
						<button type="button" onclick="nextStep()"
							class="next-step px-6 py-3 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 transition-colors shadow-sm">
							Next: Job Details <i class="fas fa-arrow-right ml-2"></i>
						</button>
					</div>
				</div>

				<!-- Step 2: Job Details -->
				<div class="form-step hidden" id="step2">
					<div class="px-8 py-6 border-b border-gray-200">
						<h2 class="text-xl font-bold text-gray-800 flex items-center">
							<i class="fas fa-tasks text-blue-500 mr-2"></i> Job Details
						</h2>
						<p class="text-gray-600 mt-1">Specify the job type,
							arrangement, and requirements</p>
					</div>

					<div class="p-8 space-y-6">
						<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
							<div>
								<label for="jobType"
									class="block text-sm font-medium text-gray-700 mb-1">
									Job Type <span class="text-red-500">*</span>
								</label>
								<div class="relative">
									<select id="jobType" name="jobType" required
										class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors appearance-none bg-white">
										<option value="">Select Job Type</option>
										<option value="full-time">Full Time</option>
										<option value="part-time">Part Time</option>
										<option value="contract">Contract</option>
										<option value="temporary">Temporary</option>
										<option value="internship">Internship</option>
									</select>
									<div
										class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-2 text-gray-700">
										<i class="fas fa-chevron-down"></i>
									</div>
								</div>
							</div>

							<div>
								<label for="arrangementType"
									class="block text-sm font-medium text-gray-700 mb-1">
									Work Arrangement <span class="text-red-500">*</span>
								</label>
								<div class="relative">
									<select id="arrangementType" name="arrangementType" required
										class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors appearance-none bg-white">
										<option value="">Select Arrangement</option>
										<option value="on-site">On-site</option>
										<option value="remote">Remote</option>
										<option value="hybrid">Hybrid</option>
									</select>
									<div
										class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-2 text-gray-700">
										<i class="fas fa-chevron-down"></i>
									</div>
								</div>
							</div>
						</div>

						<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
							<div>
								<label for="experienceLevel"
									class="block text-sm font-medium text-gray-700 mb-1">
									Experience Level <span class="text-red-500">*</span>
								</label>
								<div class="relative">
									<select id="experienceLevel" name="experienceLevel" required
										class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors appearance-none bg-white">
										<option value="">Select Experience Level</option>
										<option value="entry">Entry Level</option>
										<option value="mid">Mid Level</option>
										<option value="senior">Senior Level</option>
										<option value="executive">Executive</option>
									</select>
									<div
										class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-2 text-gray-700">
										<i class="fas fa-chevron-down"></i>
									</div>
								</div>
							</div>

							<div>
								<label for="vacanciesCount"
									class="block text-sm font-medium text-gray-700 mb-1">
									Number of Vacancies <span class="text-red-500">*</span>
								</label> <input type="number" id="vacanciesCount" name="vacanciesCount"
									min="1" required value="1"
									class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors">
							</div>
						</div>

						<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
							<div>
								<label for="minExperience"
									class="block text-sm font-medium text-gray-700 mb-1">
									Minimum Experience (Years) <span class="text-red-500">*</span>
								</label> <input type="number" id="minExperience" name="minExperience"
									min="0" step="0.5" required placeholder="0"
									class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors">
							</div>

							<div>
								<label for="maxExperience"
									class="block text-sm font-medium text-gray-700 mb-1">
									Maximum Experience (Years) <span class="text-red-500">*</span>
								</label> <input type="number" id="maxExperience" name="maxExperience"
									min="0" step="0.5" required placeholder="5"
									class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors">
							</div>
						</div>
					</div>

					<div
						class="flex justify-between px-8 py-6 bg-gray-50 border-t border-gray-200">
						<button type="button" onclick="prevStep()"
							class="prev-step px-6 py-3 bg-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2 transition-colors">
							<i class="fas fa-arrow-left mr-2"></i> Back
						</button>
						<button type="button" onclick="nextStep()"
							class="next-step px-6 py-3 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 transition-colors shadow-sm">
							Next: Skills <i class="fas fa-arrow-right ml-2"></i>
						</button>
					</div>
				</div>

				<!-- Step 3: Skills Section -->
				<!-- Step 3: Skills Section -->
				<div class="form-step hidden" id="step3">
					<div class="px-8 py-6 border-b border-gray-200">
						<h2 class="text-xl font-bold text-gray-800 flex items-center">
							<i class="fas fa-tools text-blue-500 mr-2"></i> Required Skills &
							Qualifications
						</h2>
						<p class="text-gray-600 mt-1">Specify the technical skills,
							tools, and qualifications required for this position</p>
					</div>

					<div class="p-8 space-y-8">
						<!-- Skills Input Section -->
						<div
							class="bg-gradient-to-br from-blue-50 to-indigo-50 rounded-2xl p-6 border border-blue-100 shadow-sm">
							<div class="flex items-center mb-4">
								<div class="bg-blue-100 p-2 rounded-lg mr-3">
									<i class="fas fa-plus-circle text-blue-600"></i>
								</div>
								<div>
									<h3 class="text-lg font-semibold text-gray-800">Add
										Required Skills</h3>
									<p class="text-gray-600 text-sm">Add skills, technologies,
										or tools. Press Enter or click Add.</p>
								</div>
							</div>

							<div class="flex flex-col sm:flex-row gap-3 mb-4">
								<div class="flex-1 relative">
									<div
										class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
										<i class="fas fa-search text-gray-400"></i>
									</div>
									<input type="text" id="skillInput"
										class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-all duration-200 shadow-sm"
										placeholder="e.g., JavaScript, React, Python, AWS, Docker, Project Management..."
										onkeypress="handleSkillInputKeypress(event)">
									<div class="absolute inset-y-0 right-0 pr-3 flex items-center">
										<span
											class="text-xs text-gray-500 bg-gray-100 px-2 py-1 rounded">Enter</span>
									</div>
								</div>
								<button type="button" onclick="addSkill()"
									class="bg-blue-600 hover:bg-blue-700 text-white px-6 py-3 rounded-xl transition-all duration-200 flex items-center justify-center shadow-sm hover:shadow-md transform hover:-translate-y-0.5">
									<i class="fas fa-plus mr-2"></i> Add Skill
								</button>
							</div>

							<!-- Popular Skills Quick Add -->
							<div class="mb-4">
								<p class="text-sm text-gray-600 mb-2">Quick add popular
									skills:</p>
								<div class="flex flex-wrap gap-2">
									<button type="button" onclick="addQuickSkill('JavaScript')"
										class="bg-white border border-gray-300 text-gray-700 px-3 py-1 rounded-lg text-sm hover:bg-gray-50 transition-colors">
										JavaScript</button>
									<button type="button" onclick="addQuickSkill('React')"
										class="bg-white border border-gray-300 text-gray-700 px-3 py-1 rounded-lg text-sm hover:bg-gray-50 transition-colors">
										React</button>
									<button type="button" onclick="addQuickSkill('Python')"
										class="bg-white border border-gray-300 text-gray-700 px-3 py-1 rounded-lg text-sm hover:bg-gray-50 transition-colors">
										Python</button>
									<button type="button" onclick="addQuickSkill('AWS')"
										class="bg-white border border-gray-300 text-gray-700 px-3 py-1 rounded-lg text-sm hover:bg-gray-50 transition-colors">
										AWS</button>
									<button type="button" onclick="addQuickSkill('SQL')"
										class="bg-white border border-gray-300 text-gray-700 px-3 py-1 rounded-lg text-sm hover:bg-gray-50 transition-colors">
										SQL</button>
								</div>
							</div>

							<!-- Skills Display -->
							<div id="skillsContainer"
								class="min-h-20 p-4 border-2 border-dashed border-blue-200 rounded-xl bg-white transition-all duration-300">
								<div
									class="text-gray-400 text-sm text-center flex flex-col items-center justify-center h-16"
									id="noSkillsMessage">
									<i class="fas fa-tags text-2xl mb-2"></i>
									<p>No skills added yet. Start typing above to add required
										skills.</p>
								</div>
							</div>

							<!-- Skills Counter -->
							<div class="flex justify-between items-center mt-3 text-sm">
								<span class="text-gray-600" id="skillsCounter">0 skills
									added</span>
								<button type="button" onclick="clearAllSkills()"
									class="text-red-600 hover:text-red-700 font-medium flex items-center">
									<i class="fas fa-trash-alt mr-1"></i> Clear All
								</button>
							</div>

							<!-- Hidden input to store skills for form submission -->
							<input type="hidden" id="skillsHiddenInput" name="skills"
								value="">
						</div>

						<!-- Skill Configuration Cards -->
						<div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
							<!-- Proficiency Level Card -->
							<div
								class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm hover:shadow-md transition-shadow">
								<div class="flex items-center mb-4">
									<div class="bg-green-100 p-2 rounded-lg mr-3">
										<i class="fas fa-chart-line text-green-600"></i>
									</div>
									<h3 class="text-lg font-semibold text-gray-800">Proficiency
										Level</h3>
								</div>
								<p class="text-gray-600 text-sm mb-4">Expected skill level
									for this position</p>
								<div class="space-y-3">
									<div class="relative">
										<select id="skillLevel" name="skillLevel"
											class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500 transition-colors appearance-none bg-white shadow-sm">
											<option value="beginner">Beginner - Basic
												understanding</option>
											<option value="intermediate" selected>Intermediate -
												Comfortable & productive</option>
											<option value="advanced">Advanced - Deep expertise</option>
											<option value="expert">Expert - Can mentor others</option>
										</select>
										<div
											class="pointer-events-none absolute inset-y-0 right-0 pr-3 flex items-center">
											<i class="fas fa-chevron-down text-gray-400"></i>
										</div>
									</div>
									<div class="flex items-center text-sm text-gray-500">
										<i class="fas fa-info-circle mr-2 text-blue-500"></i> <span>Most
											positions require intermediate level skills</span>
									</div>
								</div>
							</div>

							<!-- Skill Importance Card -->
							<div
								class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm hover:shadow-md transition-shadow">
								<div class="flex items-center mb-4">
									<div class="bg-orange-100 p-2 rounded-lg mr-3">
										<i class="fas fa-exclamation-circle text-orange-600"></i>
									</div>
									<h3 class="text-lg font-semibold text-gray-800">Skill
										Importance</h3>
								</div>
								<p class="text-gray-600 text-sm mb-4">How critical are these
									skills for the role?</p>
								<div class="space-y-3">
									<div class="relative">
										<select id="skillImportance" name="skillImportance"
											class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500 transition-colors appearance-none bg-white shadow-sm">
											<option value="required" selected>Required - Must
												have</option>
											<option value="preferred">Preferred - Strongly
												desired</option>
											<option value="nice-to-have">Nice to Have - Bonus
												skills</option>
										</select>
										<div
											class="pointer-events-none absolute inset-y-0 right-0 pr-3 flex items-center">
											<i class="fas fa-chevron-down text-gray-400"></i>
										</div>
									</div>
									<div class="flex items-center text-sm text-gray-500">
										<i class="fas fa-lightbulb mr-2 text-yellow-500"></i> <span>Required
											skills are deal-breakers for candidates</span>
									</div>
								</div>
							</div>
						</div>

						<!-- Additional Skills Notes -->
						<div
							class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm hover:shadow-md transition-shadow">
							<div class="flex items-center mb-4">
								<div class="bg-purple-100 p-2 rounded-lg mr-3">
									<i class="fas fa-sticky-note text-purple-600"></i>
								</div>
								<div>
									<h3 class="text-lg font-semibold text-gray-800">Additional
										Requirements</h3>
									<p class="text-gray-600 text-sm">Certifications, soft
										skills, or specific qualifications</p>
								</div>
							</div>
							<div class="space-y-4">
								<textarea id="skillsNotes" name="skillsNotes"
									class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors h-32 resize-none shadow-sm"
									placeholder="Examples:&#10;• AWS Certification required&#10;• Experience with Agile methodologies&#10;• Strong communication skills&#10;• Portfolio of previous work&#10;• Specific degree or certification..."></textarea>
								<div
									class="flex justify-between items-center text-sm text-gray-500">
									<div class="flex items-center">
										<i class="fas fa-bullseye mr-2 text-green-500"></i> <span>Be
											specific about must-have qualifications</span>
									</div>
									<span id="skillsNotesCounter">0/500 characters</span>
								</div>
							</div>
						</div>

						<!-- Skills Preview -->
						<div class="bg-gray-50 rounded-xl p-6 border border-gray-200">
							<h3
								class="text-lg font-semibold text-gray-800 mb-4 flex items-center">
								<i class="fas fa-eye mr-2 text-blue-500"></i> Skills Preview
							</h3>
							<div id="skillsPreview" class="text-gray-600 text-sm">
								<p class="text-center py-4">Add skills to see preview</p>
							</div>
						</div>
					</div>

					<div
						class="flex justify-between items-center px-8 py-6 bg-gray-50 border-t border-gray-200">
						<button type="button" onclick="prevStep()"
							class="prev-step px-6 py-3 bg-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2 transition-all duration-200 transform hover:-translate-x-1 flex items-center shadow-sm">
							<i class="fas fa-arrow-left mr-2"></i> Back to Job Details
						</button>

						<div class="flex items-center space-x-4">
							<span class="text-sm text-gray-500 hidden sm:block"
								id="step3Status"> <span id="skillsCount">0</span> skills
								added
							</span>
							<button type="button" onclick="nextStep()"
								class="next-step px-8 py-3 bg-blue-600 text-white font-semibold rounded-lg hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 transition-all duration-200 transform hover:-translate-y-0.5 shadow-sm hover:shadow-md flex items-center">
								Continue to Location & Salary <i class="fas fa-arrow-right ml-2"></i>
							</button>
						</div>
					</div>
				</div>

				<!-- Step 4: Location & Salary -->
				<div class="form-step hidden" id="step4">
					<div class="px-8 py-6 border-b border-gray-200">
						<h2 class="text-xl font-bold text-gray-800 flex items-center">
							<i class="fas fa-map-marker-alt text-blue-500 mr-2"></i> Location
							& Salary
						</h2>
						<p class="text-gray-600 mt-1">Specify where the job is based
							and compensation details</p>
					</div>

					<div class="p-8 space-y-6">
						<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
							<div>
								<label for="country"
									class="block text-sm font-medium text-gray-700 mb-1">
									Country <span class="text-red-500">*</span>
								</label>
								<div class="relative">
									<select id="country" name="country" required
										onchange="loadStates()"
										class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors appearance-none bg-white">
										<option value="">Select Country</option>
										<%
										CountryDAO db = new CountryDAO();
										ResultSet rs = db.getAllCountries();
										while (rs.next()) {
										%>
										<option value="<%=rs.getInt("country_id")%>">
											<%=rs.getString("country_name")%>
										</option>
										<%
										}
										%>
									</select>
									<div
										class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-2 text-gray-700">
										<i class="fas fa-chevron-down"></i>
									</div>
								</div>
							</div>

							<div>
								<label for="state"
									class="block text-sm font-medium text-gray-700 mb-1">
									State <span class="text-red-500">*</span>
								</label>
								<div class="relative">
									<select id="state" name="state" required
										onchange="loadCities()"
										class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors appearance-none bg-white">
										<option value="">Select State</option>
									</select>
									<div
										class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-2 text-gray-700">
										<i class="fas fa-chevron-down"></i>
									</div>
								</div>
							</div>
						</div>

						<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
							<div>
								<label for="city"
									class="block text-sm font-medium text-gray-700 mb-1">
									City <span class="text-red-500">*</span>
								</label>
								<div class="relative">
									<select id="city" name="city" required
										class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors appearance-none bg-white">
										<option value="">Select City</option>
									</select>
									<div
										class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-2 text-gray-700">
										<i class="fas fa-chevron-down"></i>
									</div>
								</div>
							</div>

							<div class="flex items-end">
								<div class="flex items-center h-10 w-full">
									<input type="checkbox" id="salaryNegotiable"
										name="salaryNegotiable"
										class="h-5 w-5 text-blue-600 focus:ring-blue-500 border-gray-300 rounded">
									<label for="salaryNegotiable"
										class="ml-2 block text-sm text-gray-700"> Salary is
										negotiable </label>
								</div>
							</div>
						</div>

						<div class="border-t border-gray-200 pt-6">
							<h3 class="text-lg font-medium text-gray-800 mb-4">Salary
								Information</h3>

							<div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-4">
								<div>
									<label for="minSalary"
										class="block text-sm font-medium text-gray-700 mb-1">
										Minimum Salary </label> <input type="number" id="minSalary"
										name="minSalary" min="0" placeholder="30000"
										class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors">
								</div>

								<div>
									<label for="maxSalary"
										class="block text-sm font-medium text-gray-700 mb-1">
										Maximum Salary </label> <input type="number" id="maxSalary"
										name="maxSalary" min="0" placeholder="60000"
										class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors">
								</div>
							</div>

							<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
								<div>
									<label for="salaryCurrency"
										class="block text-sm font-medium text-gray-700 mb-1">
										Salary Currency </label>
									<div class="relative">
										<select id="salaryCurrency" name="salaryCurrency"
											class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors appearance-none bg-white">
											<option value="usd">USD - US Dollar</option>
											<option value="eur">EUR - Euro</option>
											<option value="gbp">GBP - British Pound</option>
											<option value="cad">CAD - Canadian Dollar</option>
											<option value="aud">AUD - Australian Dollar</option>
											<option value="inr">INR - Indian Rupee</option>
										</select>
										<div
											class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-2 text-gray-700">
											<i class="fas fa-chevron-down"></i>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>

					<div
						class="flex justify-between px-8 py-6 bg-gray-50 border-t border-gray-200">
						<button type="button" onclick="prevStep()"
							class="prev-step px-6 py-3 bg-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2 transition-colors">
							<i class="fas fa-arrow-left mr-2"></i> Back
						</button>
						<button type="button" onclick="nextStep()"
							class="next-step px-6 py-3 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 transition-colors shadow-sm">
							Next: Application Details <i class="fas fa-arrow-right ml-2"></i>
						</button>
					</div>
				</div>

				<!-- Step 5: Application Details -->
				<div class="form-step hidden" id="step5">
					<div class="px-8 py-6 border-b border-gray-200">
						<h2 class="text-xl font-bold text-gray-800 flex items-center">
							<i class="fas fa-clipboard-check text-blue-500 mr-2"></i>
							Application Details
						</h2>
						<p class="text-gray-600 mt-1">Set the application deadline and
							finalize the job posting</p>
					</div>

					<div class="p-8 space-y-6">
						<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
							<div>
								<label for="applicationDeadline"
									class="block text-sm font-medium text-gray-700 mb-1">
									Application Deadline <span class="text-red-500">*</span>
								</label> <input type="date" id="applicationDeadline"
									name="applicationDeadline" required
									class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors">
							</div>

							<div class="flex items-center justify-center">
								<div
									class="bg-blue-50 border border-blue-200 rounded-lg p-4 text-center">
									<i class="fas fa-clock text-blue-500 text-2xl mb-2"></i>
									<p class="text-sm text-blue-700">Job will be active for 30
										days</p>
								</div>
							</div>
						</div>

						<div class="bg-yellow-50 border border-yellow-200 rounded-lg p-4">
							<div class="flex">
								<div class="flex-shrink-0">
									<i class="fas fa-exclamation-triangle text-yellow-400"></i>
								</div>
								<div class="ml-3">
									<h3 class="text-sm font-medium text-yellow-800">Review
										your information</h3>
									<div class="mt-2 text-sm text-yellow-700">
										<p>Please make sure all the information you've provided is
											accurate before submitting. You won't be able to edit some
											details after posting.</p>
									</div>
								</div>
							</div>
						</div>
					</div>

					<div
						class="flex justify-between px-8 py-6 bg-gray-50 border-t border-gray-200">
						<button type="button" onclick="prevStep()"
							class="prev-step px-6 py-3 bg-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2 transition-colors">
							<i class="fas fa-arrow-left mr-2"></i> Back
						</button>
						<div class="space-x-4">
							<button type="reset" onclick="resetSkills()"
								class="px-6 py-3 bg-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2 transition-colors">
								Reset Form</button>
							<button type="submit"
								class="px-6 py-3 bg-green-600 text-white font-medium rounded-lg hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-green-500 focus:ring-offset-2 transition-colors shadow-sm">
								<i class="fas fa-paper-plane mr-2"></i> Post Job
							</button>
						</div>
					</div>
				</div>
			</form>
		</div>
	</div>

	<script>
	// =============================================
	// GLOBAL VARIABLES AND INITIALIZATION
	// =============================================

	// Track current step in multi-step form
	let currentStep = 0;

	// Get all form steps and progress indicators
	const formSteps = document.querySelectorAll('.form-step');
	const stepIndicators = document.querySelectorAll('.step-indicator');
	const progressBars = document.querySelectorAll('.step-indicator + .h-1');

	// Store skills added by user
	let skills = [];

	// Initialize form when page loads
	document.addEventListener('DOMContentLoaded', function() {
	    initializeForm();
	    updateSkillsDisplay();
	    updateSkillsPreview();
	});

	// =============================================
	// FORM INITIALIZATION
	// =============================================

	function initializeForm() {
	    // Set date restrictions for application deadline
	    const today = new Date();
	    const formattedDate = today.toISOString().split('T')[0];
	    
	    // Set minimum date to today and default to 30 days from now
	    document.getElementById('applicationDeadline').min = formattedDate;
	    
	    const defaultDeadline = new Date();
	    defaultDeadline.setDate(today.getDate() + 30);
	    const formattedDefault = defaultDeadline.toISOString().split('T')[0];
	    document.getElementById('applicationDeadline').value = formattedDefault;
	    
	    // Add character counter for job description
	    const jobDescription = document.getElementById('jobDescription');
	    const charCount = document.getElementById('charCount');
	    
	    jobDescription.addEventListener('input', function() {
	        const length = this.value.length;
	        charCount.textContent = `${length} characters`;
	        
	        // Show warning if description is too short
	        if (length < 100) {
	            charCount.classList.add('text-red-500');
	        } else {
	            charCount.classList.remove('text-red-500');
	        }
	    });

	    // Add event listeners for skills section
	    const skillLevel = document.getElementById('skillLevel');
	    const skillImportance = document.getElementById('skillImportance');
	    const skillsNotes = document.getElementById('skillsNotes');
	    
	    if (skillLevel) {
	        skillLevel.addEventListener('change', updateSkillsPreview);
	    }
	    
	    if (skillImportance) {
	        skillImportance.addEventListener('change', updateSkillsPreview);
	    }
	    
	    if (skillsNotes) {
	        skillsNotes.addEventListener('input', function() {
	            const count = this.value.length;
	            document.getElementById('skillsNotesCounter').textContent = `${count}/500 characters`;
	            
	            if (count > 450) {
	                document.getElementById('skillsNotesCounter').classList.add('text-orange-500');
	            } else {
	                document.getElementById('skillsNotesCounter').classList.remove('text-orange-500');
	            }
	        });
	    }
	}

	// =============================================
	// STEP NAVIGATION
	// =============================================

	function nextStep() {
	    // Validate current step before proceeding
	    if (validateStep(currentStep)) {
	        currentStep++;
	        showStep(currentStep);
	    }
	}

	function prevStep() {
	    // Go back to previous step
	    currentStep--;
	    showStep(currentStep);
	}

	function showStep(stepIndex) {
	    // Hide all steps
	    formSteps.forEach(step => {
	        step.classList.add('hidden');
	        step.classList.remove('active');
	    });
	    
	    // Show current step
	    formSteps[stepIndex].classList.remove('hidden');
	    formSteps[stepIndex].classList.add('active');
	    
	    // Update step indicators (the circles)
	    stepIndicators.forEach((indicator, index) => {
	        if (index <= stepIndex) {
	            // Active step - blue background
	            indicator.classList.add('active', 'bg-blue-500', 'text-white');
	            indicator.classList.remove('bg-gray-300', 'text-gray-600');
	        } else {
	            // Inactive step - gray background
	            indicator.classList.remove('active', 'bg-blue-500', 'text-white');
	            indicator.classList.add('bg-gray-300', 'text-gray-600');
	        }
	    });
	    
	    // Update progress bars between steps
	    progressBars.forEach((bar, index) => {
	        if (index < stepIndex) {
	            // Completed section - blue
	            bar.classList.remove('bg-gray-300');
	            bar.classList.add('bg-blue-500');
	        } else {
	            // Incomplete section - gray
	            bar.classList.remove('bg-blue-500');
	            bar.classList.add('bg-gray-300');
	        }
	    });
	}

	// =============================================
	// FORM VALIDATION
	// =============================================

	function validateStep(stepIndex) {
	    let isValid = true;
	    const currentStepElement = formSteps[stepIndex];
	    
	    // Clear previous error messages
	    clearErrorMessages(currentStepElement);
	    
	    // Check all required fields in current step
	    const requiredFields = currentStepElement.querySelectorAll('[required]');
	    requiredFields.forEach(field => {
	        if (!field.value.trim()) {
	            isValid = false;
	            showFieldError(field, 'This field is required');
	        }
	    });
	    
	    // Step-specific validations
	    switch(stepIndex) {
	        case 0: // Basic Information Step
	            const jobDesc = document.getElementById('jobDescription');
	            if (jobDesc.value.length < 100) {
	                isValid = false;
	                showFieldError(jobDesc, 'Job description must be at least 100 characters');
	            }
	            break;
	            
	        case 1: // Job Details Step
	            const minExp = parseInt(document.getElementById('minExperience').value);
	            const maxExp = parseInt(document.getElementById('maxExperience').value);
	            
	            if (minExp > maxExp) {
	                isValid = false;
	                alert('❌ Minimum experience cannot be greater than maximum experience');
	            }
	            break;
	            
	        case 2: // Skills Step
	            if (skills.length === 0) {
	                isValid = false;
	                alert('💡 Please add at least one required skill for this position');
	            }
	            break;
	            
	        case 3: // Location & Salary Step
	            const minSalary = document.getElementById('minSalary').value;
	            const maxSalary = document.getElementById('maxSalary').value;
	            
	            if (minSalary && maxSalary && parseInt(minSalary) > parseInt(maxSalary)) {
	                isValid = false;
	                alert('💰 Minimum salary cannot be greater than maximum salary');
	            }
	            break;
	    }
	    
	    return isValid;
	}

	// Show error message for a specific field
	function showFieldError(field, message) {
	    field.classList.add('border-red-500');
	    const errorMsg = document.createElement('p');
	    errorMsg.className = 'error-message text-red-500 text-xs mt-1';
	    errorMsg.textContent = message;
	    field.parentNode.appendChild(errorMsg);
	}

	// Clear all error messages from a container
	function clearErrorMessages(container) {
	    const errorMessages = container.querySelectorAll('.error-message');
	    errorMessages.forEach(msg => msg.remove());
	    
	    const fields = container.querySelectorAll('input, select, textarea');
	    fields.forEach(field => field.classList.remove('border-red-500'));
	}

	// =============================================
	// ENHANCED SKILLS MANAGEMENT
	// =============================================

	function addSkill() {
	    const skillInput = document.getElementById('skillInput');
	    const skillValue = skillInput.value.trim();
	    
	    // Add skill if it's not empty and not already added
	    if (skillValue && !skills.includes(skillValue)) {
	        skills.push(skillValue);
	        updateSkillsDisplay();
	        skillInput.value = '';
	        updateSkillsHiddenInput();
	        updateSkillsPreview();
	        showSkillAddedAnimation(skillValue);
	    } else if (skills.includes(skillValue)) {
	        showSkillExistsMessage(skillValue);
	    }
	}

	function addQuickSkill(skill) {
	    if (!skills.includes(skill)) {
	        skills.push(skill);
	        updateSkillsDisplay();
	        updateSkillsHiddenInput();
	        updateSkillsPreview();
	        showQuickSkillAddedAnimation(skill);
	    }
	}

	function removeSkill(skill) {
	    // Remove specific skill from array
	    skills = skills.filter(s => s !== skill);
	    updateSkillsDisplay();
	    updateSkillsHiddenInput();
	    updateSkillsPreview();
	}

	function clearAllSkills() {
	    if (skills.length > 0 && confirm('Are you sure you want to remove all skills?')) {
	        skills = [];
	        updateSkillsDisplay();
	        updateSkillsHiddenInput();
	        updateSkillsPreview();
	    }
	}

	function updateSkillsDisplay() {
	    const skillsContainer = document.getElementById('skillsContainer');
	    const noSkillsMessage = document.getElementById('noSkillsMessage');
	    const skillsCounter = document.getElementById('skillsCounter');
	    const skillsCount = document.getElementById('skillsCount');
	    const step3Status = document.getElementById('step3Status');
	    
	    skillsContainer.innerHTML = '';
	    
	    if (skills.length === 0) {
	        // Show "no skills" message
	        noSkillsMessage.style.display = 'flex';
	        skillsContainer.appendChild(noSkillsMessage);
	        skillsContainer.classList.remove('border-green-200', 'bg-green-50');
	        skillsContainer.classList.add('border-blue-200', 'bg-white');
	    } else {
	        // Hide message and show skill tags
	        noSkillsMessage.style.display = 'none';
	        skillsContainer.classList.remove('border-blue-200', 'bg-white');
	        skillsContainer.classList.add('border-green-200', 'bg-green-50');
	        
	        skills.forEach(skill => {
	            const skillTag = document.createElement('div');
	            skillTag.className = 'skill-tag bg-white border border-green-200 text-green-800 px-4 py-3 rounded-xl text-sm flex items-center justify-between space-x-3 hover:shadow-md transition-all duration-200 mb-2 last:mb-0';
	            skillTag.innerHTML = `
	                <div class="flex items-center space-x-2">
	                    <i class="fas fa-check-circle text-green-500"></i>
	                    <span class="font-medium">${skill}</span>
	                </div>
	                <button type="button" onclick="removeSkill('${skill}')" 
	                    class="text-red-400 hover:text-red-600 hover:bg-red-50 p-1 rounded-full transition-colors"
	                    title="Remove skill">
	                    <i class="fas fa-times"></i>
	                </button>
	            `;
	            skillsContainer.appendChild(skillTag);
	        });
	    }
	    
	    // Update counters
	    const count = skills.length;
	    if (skillsCounter) skillsCounter.textContent = `${count} skill${count !== 1 ? 's' : ''} added`;
	    if (skillsCount) skillsCount.textContent = count;
	    
	    // Update step status
	    if (step3Status) {
	        step3Status.innerHTML = `<span class="font-semibold ${count > 0 ? 'text-green-600' : 'text-gray-500'}">${count}</span> skills added`;
	    }
	}

	function updateSkillsHiddenInput() {
	    document.getElementById('skillsHiddenInput').value = skills.join(',');
	}

	function updateSkillsPreview() {
	    const preview = document.getElementById('skillsPreview');
	    if (!preview) return;
	    
	    if (skills.length === 0) {
	        preview.innerHTML = '<p class="text-center py-4 text-gray-500">Add skills to see preview</p>';
	        return;
	    }
	    
	    const skillLevel = document.getElementById('skillLevel');
	    const skillImportance = document.getElementById('skillImportance');
	    
	    if (!skillLevel || !skillImportance) return;
	    
	    const skillLevelText = skillLevel.options[skillLevel.selectedIndex].text;
	    const importanceText = skillImportance.options[skillImportance.selectedIndex].text;
	    
	    let html = `
	        <div class="space-y-3">
	            <div class="flex items-center justify-between">
	                <span class="font-medium">Proficiency:</span>
	                <span class="text-blue-600">${skillLevelText}</span>
	            </div>
	            <div class="flex items-center justify-between">
	                <span class="font-medium">Importance:</span>
	                <span class="text-blue-600">${importanceText}</span>
	            </div>
	            <div class="border-t pt-3">
	                <span class="font-medium block mb-2">Required Skills:</span>
	                <div class="flex flex-wrap gap-1">
	    `;
	    
	    skills.forEach(skill => {
	        html += `<span class="bg-blue-100 text-blue-800 px-2 py-1 rounded text-xs">${skill}</span>`;
	    });
	    
	    html += `</div></div></div>`;
	    preview.innerHTML = html;
	}

	function handleSkillInputKeypress(event) {
	    if (event.key === 'Enter') {
	        event.preventDefault();
	        addSkill();
	    }
	}

	function showSkillAddedAnimation(skill) {
	    // Create a temporary success message
	    const tempMsg = document.createElement('div');
	    tempMsg.className = 'fixed top-4 right-4 bg-green-500 text-white px-4 py-2 rounded-lg shadow-lg z-50 transform translate-x-full transition-transform duration-300';
	    tempMsg.innerHTML = `<i class="fas fa-check-circle mr-2"></i> Added: ${skill}`;
	    document.body.appendChild(tempMsg);
	    
	    // Animate in
	    setTimeout(() => {
	        tempMsg.classList.remove('translate-x-full');
	    }, 100);
	    
	    // Remove after 2 seconds
	    setTimeout(() => {
	        tempMsg.classList.add('translate-x-full');
	        setTimeout(() => {
	            document.body.removeChild(tempMsg);
	        }, 300);
	    }, 2000);
	}

	function showQuickSkillAddedAnimation(skill) {
	    const skillInput = document.getElementById('skillInput');
	    skillInput.value = skill;
	    setTimeout(() => {
	        skillInput.value = '';
	    }, 100);
	    showSkillAddedAnimation(skill);
	}

	function showSkillExistsMessage(skill) {
	    const tempMsg = document.createElement('div');
	    tempMsg.className = 'fixed top-4 right-4 bg-yellow-500 text-white px-4 py-2 rounded-lg shadow-lg z-50 transform translate-x-full transition-transform duration-300';
	    tempMsg.innerHTML = `<i class="fas fa-exclamation-triangle mr-2"></i> Skill already added: ${skill}`;
	    document.body.appendChild(tempMsg);
	    
	    setTimeout(() => {
	        tempMsg.classList.remove('translate-x-full');
	    }, 100);
	    
	    setTimeout(() => {
	        tempMsg.classList.add('translate-x-full');
	        setTimeout(() => {
	            document.body.removeChild(tempMsg);
	        }, 300);
	    }, 2000);
	}

	function resetSkills() {
	    skills = [];
	    updateSkillsDisplay();
	    updateSkillsHiddenInput();
	    updateSkillsPreview();
	    document.getElementById('skillInput').value = '';
	}

	// =============================================
	// DYNAMIC DROPDOWNS (Location)
	// =============================================

	function loadStates() {
	    const countryId = document.getElementById("country").value;
	    if (!countryId) return;
	    
	    // Fetch states based on selected country
	    fetch("Country.jsp?id=" + countryId)
	        .then(response => response.text())
	        .then(data => {
	            document.getElementById("state").innerHTML = data;
	            document.getElementById("city").innerHTML = '<option value="">Select City</option>';
	        })
	        .catch(error => {
	            console.error('Error loading states:', error);
	            document.getElementById("state").innerHTML = '<option value="">Error loading states</option>';
	        });
	}

	function loadCities() {
	    const stateId = document.getElementById("state").value;
	    if (!stateId) return;
	    
	    // Fetch cities based on selected state
	    fetch("State.jsp?id=" + stateId)
	        .then(response => response.text())
	        .then(data => {
	            document.getElementById("city").innerHTML = data;
	        })
	        .catch(error => {
	            console.error('Error loading cities:', error);
	            document.getElementById("city").innerHTML = '<option value="">Error loading cities</option>';
	        });
	}

	// =============================================
	// FORM SUBMISSION
	// =============================================

	document.getElementById('jobForm').addEventListener('submit', function(e) {
	    // Validate current step before submission
	    if (!validateStep(currentStep)) {
	        e.preventDefault();
	        alert('⚠️ Please fix the errors before submitting the form.');
	        return false;
	    }
	    
	    // Final cross-step validations
	    const minSalary = document.getElementById('minSalary').value;
	    const maxSalary = document.getElementById('maxSalary').value;
	    
	    if (minSalary && maxSalary && parseInt(minSalary) > parseInt(maxSalary)) {
	        e.preventDefault();
	        alert('💰 Minimum salary cannot be greater than maximum salary');
	        return false;
	    }
	    
	    const minExp = document.getElementById('minExperience').value;
	    const maxExp = document.getElementById('maxExperience').value;
	    
	    if (parseInt(minExp) > parseInt(maxExp)) {
	        e.preventDefault();
	        alert('📅 Minimum experience cannot be greater than maximum experience');
	        return false;
	    }
	    
	    // Ensure at least one skill is added
	    if (skills.length === 0) {
	        e.preventDefault();
	        alert('💡 Please add at least one required skill for this position');
	        return false;
	    }
	    
	    // If all validations pass, form will submit
	    return true;
	});
    </script>
</body>
</html>