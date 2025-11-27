<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="dao.*"%>


<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Institute Registration Portal</title>
<script src="https://cdn.tailwindcss.com"></script>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script>
function loadStates() {
    let countryId = document.getElementById("country").value;
    fetch("Country.jsp?id=" + countryId)
        .then(res => res.text())
        .then(data => {
            document.getElementById("stateDropdown").innerHTML = data;
        });
}
function loadCities() {
    let stateId = document.getElementById("stateDropdown").value;

    fetch("State.jsp?id=" + stateId)
        .then(res => res.text())
        .then(data => {
            document.getElementById("cityDropdown").innerHTML = data;
        });
}
</script>

</head>

<body
	class="bg-gradient-to-br from-blue-900 to-purple-800 min-h-screen flex items-center justify-center p-6">
	<div
		class="max-w-6xl w-full bg-white rounded-2xl shadow-2xl overflow-hidden flex flex-col lg:flex-row">
		<!-- Left Panel -->
		<div
			class="lg:w-2/5 bg-gradient-to-br from-blue-600 to-purple-700 text-white p-8 lg:p-12">
			<div class="flex items-center mb-8">
				<div
					class="w-12 h-12 bg-white/20 rounded-xl flex items-center justify-center mr-3">
					<i class="fas fa-graduation-cap text-xl"></i>
				</div>
				<h2 class="text-2xl font-bold">EduRegister</h2>
			</div>

			<h1 class="text-3xl lg:text-4xl font-bold mb-4">Register Your
				Institute</h1>
			<p class="text-blue-100 mb-8 text-lg">Join our network of
				educational institutions and expand your reach to students
				worldwide.</p>

			<ul class="space-y-4">
				<li class="flex items-center">
					<div
						class="w-8 h-8 bg-white/20 rounded-full flex items-center justify-center mr-3">
						<i class="fas fa-check text-sm"></i>
					</div> <span>Global visibility for your institute</span>
				</li>
				<li class="flex items-center">
					<div
						class="w-8 h-8 bg-white/20 rounded-full flex items-center justify-center mr-3">
						<i class="fas fa-check text-sm"></i>
					</div> <span>Direct connection with students</span>
				</li>
				<li class="flex items-center">
					<div
						class="w-8 h-8 bg-white/20 rounded-full flex items-center justify-center mr-3">
						<i class="fas fa-check text-sm"></i>
					</div> <span>Enhanced digital presence</span>
				</li>
				<li class="flex items-center">
					<div
						class="w-8 h-8 bg-white/20 rounded-full flex items-center justify-center mr-3">
						<i class="fas fa-check text-sm"></i>
					</div> <span>Comprehensive analytics dashboard</span>
				</li>
			</ul>
		</div>

		<!-- Right Panel -->
		<div class="lg:w-3/5 p-8 lg:p-12">
			<h2 class="text-3xl font-bold text-gray-800 mb-2">Institute
				Registration</h2>
			<p class="text-gray-600 mb-8">Please fill in all the required
				details to register your institute</p>

			<!-- Success Message -->
			<div id="successMessage"
				class="hidden bg-green-500 text-white p-4 rounded-xl mb-6 flex items-center">
				<i class="fas fa-check-circle text-xl mr-3"></i>
				<div>
					<strong>Registration Successful!</strong>
					<div id="successDetails" class="text-sm"></div>
				</div>
			</div>

			<form   action="Institute_save.jsp"    id="registrationForm" class="space-y-6">
				<!-- Institute Name -->
				<div>
					<label class="block text-gray-700 font-semibold mb-2">Institute
						Name</label>
					<div class="relative">
						<div
							class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
							<i class="fas fa-university text-gray-400"></i>
						</div>
						<input type="text" id="instituteName" name="instituteName"
							class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-all duration-200"
							placeholder="Enter your institute name" required>
					</div>
				</div>
				<div class="mb-6">
					<label class="block text-gray-700 font-semibold mb-2">Select
						Institute</label>
					<div class="relative">
						<div
							class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
							<i class="fas fa-list text-gray-400"></i>
						</div>
						<select id="instituteDropdown" name ="institutionType"
							class="w-full pl-10 pr-10 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-all duration-200 appearance-none bg-white">
							<option value="">Select Institute Type</option>
							<option value="school">School</option>
							<option value="college">collega</option>
							<option value="online">online</option>
							<option value="university">university</option>
							
						</select>
						<div
							class="absolute inset-y-0 right-0 pr-3 flex items-center pointer-events-none">
							<i class="fas fa-chevron-down text-gray-400"></i>
						</div>
					</div>
				</div>

				<!-- Website URL -->
				<div>
					<label class="block text-gray-700 font-semibold mb-2">Website
						URL</label>
					<div class="relative">
						<div
							class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
							<i class="fas fa-globe text-gray-400"></i>
						</div>
						<input type="url" id="websiteUrl" name="websiteUrl"
							class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-all duration-200"
							placeholder="https://yourinstitute.com" required>
					</div>
				</div>

				<!-- Location Section -->
				<div class="grid grid-cols-1 lg:grid-cols-3 gap-4">
					<!-- Country -->
					<div>
						<label class="block text-gray-700 font-semibold mb-2">Country</label>
						<div class="relative">
							<div
								class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
								<i class="fas fa-flag text-gray-400"></i>
							</div>
							<select id="country" name="country"
								class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 appearance-none bg-white transition-all duration-200"
								onchange="loadStates()" required>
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
								class="absolute inset-y-0 right-0 pr-3 flex items-center pointer-events-none">
								<i class="fas fa-chevron-down text-gray-400"></i>
							</div>
						</div>
					</div>

					<!-- State -->
					<div>
						<label class="block text-gray-700 font-semibold mb-2">State/Province</label>
						<div class="relative">
							<div
								class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
								<i class="fas fa-map text-gray-400"></i>
							</div>
							<select id="stateDropdown" name="state"
								class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-xl"
								onchange="loadCities()" required>
								<option value="">Select State</option>
							</select>
							<div
								class="absolute inset-y-0 right-0 pr-3 flex items-center pointer-events-none">
								<i class="fas fa-chevron-down text-gray-400"></i>
							</div>
						</div>
					</div>

					<!-- City -->
					<div>
						<label class="block text-gray-700 font-semibold mb-2">City</label>
						<div class="relative">
							<div
								class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
								<i class="fas fa-city text-gray-400"></i>
							</div>
							<select id="cityDropdown" name="city"
								class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 appearance-none bg-white transition-all duration-200"
								required>
								<option value="">Select City</option>

							</select>
							<div
								class="absolute inset-y-0 right-0 pr-3 flex items-center pointer-events-none">
								<i class="fas fa-chevron-down text-gray-400"></i>
							</div>
						</div>
					</div>
				</div>

				<!-- Buttons -->
				<div class="flex flex-col sm:flex-row gap-4 pt-4">
					<button type="submit"
						class="flex-1 bg-gradient-to-r from-blue-600 to-purple-700 hover:from-blue-700 hover:to-purple-800 text-white font-semibold py-3 px-6 rounded-xl transition-all duration-200 transform hover:-translate-y-1 hover:shadow-lg flex items-center justify-center">
						<i class="fas fa-paper-plane mr-2"></i> Register Institute
					</button>
					<button type="reset"
						class="flex-1 bg-gray-100 hover:bg-gray-200 text-gray-700 font-semibold py-3 px-6 rounded-xl transition-all duration-200 border border-gray-300 flex items-center justify-center"
						onclick="resetLocationDropdowns()">
						<i class="fas fa-redo mr-2"></i> Reset Form
					</button>
				</div>
			</form>
		</div>
	</div>

	<script>
		
	</script>
</body>
</html>