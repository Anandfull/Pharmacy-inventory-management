<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Career Opportunities - Join Our Team</title>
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

.file-upload-area {
	transition: all 0.3s ease;
}

.file-upload-area.dragover {
	background-color: #f0f9ff;
	border-color: #7dd3fc;
	box-shadow: 0 0 0 3px rgba(125, 211, 252, 0.3);
}

.progress-bar {
	height: 6px;
	background-color: #e0f2fe;
	border-radius: 3px;
	overflow: hidden;
}

.progress-fill {
	height: 100%;
	background: linear-gradient(90deg, #7dd3fc, #38bdf8);
	border-radius: 3px;
	transition: width 0.5s ease;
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

.gradient-text {
	background: linear-gradient(90deg, #0ea5e9, #d946ef);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	background-clip: text;
}

.checkmark {
	width: 22px;
	height: 22px;
	border-radius: 50%;
	display: block;
	stroke-width: 2;
	stroke: #fff;
	stroke-miterlimit: 10;
	box-shadow: inset 0px 0px 0px #0ea5e9;
	animation: fill .4s ease-in-out .4s forwards, scale .3s ease-in-out .9s both;
}

.checkmark__circle {
	stroke-dasharray: 166;
	stroke-dashoffset: 166;
	stroke-width: 2;
	stroke-miterlimit: 10;
	stroke: #0ea5e9;
	fill: none;
	animation: stroke 0.6s cubic-bezier(0.65, 0, 0.45, 1) forwards;
}

.checkmark__check {
	transform-origin: 50% 50%;
	stroke-dasharray: 48;
	stroke-dashoffset: 48;
	animation: stroke 0.3s cubic-bezier(0.65, 0, 0.45, 1) 0.8s forwards;
}

@keyframes stroke {
	100% {
		stroke-dashoffset: 0;
	}
}

@keyframes scale {
	0%, 100% {
		transform: none;
	}
	50% {
		transform: scale3d(1.1, 1.1, 1);
	}
}

@keyframes fill {
	100% {
		box-shadow: inset 0px 0px 0px 30px #0ea5e9;
	}
}
</style>
</head>
<body class="font-sans gradient-bg text-gray-700">
	<header
		class="bg-white shadow-sm sticky top-0 z-50 border-b border-gray-100">
		<div
			class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
			<a href="index.html" class="flex items-center space-x-2">
				<div
					class="w-10 h-10 rounded-full bg-blue-50 flex items-center justify-center relative">
					<div class="pulse-ring"></div>
					<i class="fas fa-briefcase text-blue-600 text-xl"></i>
				</div>
				<h1 class="text-2xl font-bold text-gray-800">JobPortal</h1>
			</a>
			<nav class="hidden md:flex space-x-6 text-gray-600 text-lg">
				<a href="Home.jsp" class="hover:text-blue-600 transition">Home</a> <a
					href="Featured_Jobs.jsp" class="font-semibold text-blue-600 border-b-2 border-blue-600">Jobs</a>
				<a href="companies.jsp"
					class="hover:text-blue-600 transition">Companies</a>
				<a href="profileuser.jsp" class="hover:text-blue-600 transition">Profile</a>
				<div class="relative group">
					<button class="flex items-center space-x-1 hover:text-blue-600">
						<i class="fas fa-user-circle"></i> <span>John Doe</span> <i
							class="fas fa-chevron-down text-sm"></i>
					</button>
					<div
						class="absolute right-0 mt-2 w-48 bg-white rounded-lg shadow-lg py-2 hidden group-hover:block border border-gray-100 z-50 animate-slide-up">
						<a href="dashboard.html"
							class="block px-4 py-2 text-gray-700 hover:bg-blue-50 transition"><i
							class="fas fa-tachometer-alt mr-2"></i>Dashboard</a> <a
							href="profileuser.jsp"
							class="block px-4 py-2 text-gray-700 hover:bg-blue-50 transition"><i
							class="fas fa-user-edit mr-2"></i>Edit Profile</a> <a
							href="applications.html"
							class="block px-4 py-2 text-gray-700 hover:bg-blue-50 transition"><i
							class="fas fa-file-alt mr-2"></i>My Applications</a>
						<div class="border-t my-1"></div>
						<a href="index.html"
							class="block px-4 py-2 text-gray-700 hover:bg-blue-50 transition"><i
							class="fas fa-sign-out-alt mr-2"></i>Logout</a>
					</div>
				</div>
			</nav>
			<button class="md:hidden text-gray-600 text-2xl">
				<i class="fas fa-bars"></i>
			</button>
		</div>
	</header>

	<!-- Header -->
	<header class="relative overflow-hidden bg-white shadow-soft">
		<!-- Floating background elements -->
		<div class="floating-shape w-64 h-64 -top-32 -right-20 opacity-40 animate-float"></div>
		<div class="floating-shape w-40 h-40 -bottom-16 -left-10 opacity-30 animate-float" style="animation-delay: 2s;"></div>
		<div class="floating-shape w-24 h-24 top-1/4 left-1/4 opacity-20 animate-float" style="animation-delay: 4s;"></div>
		
		<div
			class="absolute inset-0 bg-gradient-to-r from-primary-50 to-accent-50 opacity-70"></div>
		<div class="container mx-auto px-4 py-12 relative z-10">
			<div class="max-w-3xl mx-auto text-center animate-fade-in">
				<h1 class="text-4xl md:text-5xl font-bold text-gray-800 mb-4">Join
					Our <span class="gradient-text">Innovative</span> Team</h1>
				<p class="text-xl text-gray-600 max-w-2xl mx-auto animate-slide-up" style="animation-delay: 0.2s;">We're looking
					for passionate individuals to help us shape the future of
					technology.</p>
				<div class="mt-8 flex justify-center animate-slide-up" style="animation-delay: 0.4s;">
					<div
						class="inline-flex rounded-full bg-primary-100 px-4 py-2 text-primary-700 font-medium shadow-sm">
						<i class="fas fa-bolt mr-2 mt-1"></i> Multiple positions available
					</div>
				</div>
			</div>
		</div>
		<div
			class="absolute bottom-0 left-0 right-0 h-2 bg-gradient-to-r from-primary-400 to-accent-400"></div>
	</header>

	<div class="container mx-auto px-4 py-12 max-w-6xl">
		<div class="flex flex-col lg:flex-row gap-8">
			<!-- Job Details Section -->
			<div class="lg:w-2/3">
				<div class="bg-white rounded-2xl shadow-soft p-8 mb-8 card-hover animate-on-scroll">
					<div
						class="flex flex-col md:flex-row md:items-start justify-between mb-8">
						<div>
							<h2 class="text-3xl font-bold text-gray-800">Senior Frontend
								Developer</h2>
							<div class="flex flex-wrap gap-2 mt-3">
								<span
									class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-primary-100 text-primary-800 animate-pulse-slow">
									<i class="fas fa-laptop-code mr-1"></i> Engineering
								</span> <span
									class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-green-100 text-green-800">
									Full-time </span> <span
									class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-purple-100 text-purple-800">
									Remote Friendly </span>
							</div>
						</div>
						<button
							class="mt-4 md:mt-0 inline-flex items-center px-4 py-2 border border-primary-500 text-primary-600 font-medium rounded-lg hover:bg-primary-50 transition duration-200 hover:shadow-md">
							<i class="far fa-bookmark mr-2"></i> Save Job
						</button>
					</div>

					<div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
						<div
							class="flex items-center text-gray-600 bg-gray-50 p-3 rounded-lg transition hover:bg-primary-50 hover:shadow-sm">
							<div
								class="flex items-center justify-center w-10 h-10 rounded-lg bg-primary-100 text-primary-600 mr-4">
								<i class="fas fa-map-marker-alt"></i>
							</div>
							<div>
								<p class="text-sm text-gray-500">Location</p>
								<p class="font-medium">Remote / New York, NY</p>
							</div>
						</div>
						<div
							class="flex items-center text-gray-600 bg-gray-50 p-3 rounded-lg transition hover:bg-primary-50 hover:shadow-sm">
							<div
								class="flex items-center justify-center w-10 h-10 rounded-lg bg-primary-100 text-primary-600 mr-4">
								<i class="fas fa-dollar-sign"></i>
							</div>
							<div>
								<p class="text-sm text-gray-500">Salary</p>
								<p class="font-medium">$90,000 - $120,000 per year</p>
							</div>
						</div>
						<div
							class="flex items-center text-gray-600 bg-gray-50 p-3 rounded-lg transition hover:bg-primary-50 hover:shadow-sm">
							<div
								class="flex items-center justify-center w-10 h-10 rounded-lg bg-primary-100 text-primary-600 mr-4">
								<i class="fas fa-briefcase"></i>
							</div>
							<div>
								<p class="text-sm text-gray-500">Department</p>
								<p class="font-medium">Product & Engineering</p>
							</div>
						</div>
						<div
							class="flex items-center text-gray-600 bg-gray-50 p-3 rounded-lg transition hover:bg-primary-50 hover:shadow-sm">
							<div
								class="flex items-center justify-center w-10 h-10 rounded-lg bg-primary-100 text-primary-600 mr-4">
								<i class="fas fa-clock"></i>
							</div>
							<div>
								<p class="text-sm text-gray-500">Posted</p>
								<p class="font-medium">2 days ago</p>
							</div>
						</div>
					</div>

					<div class="border-t border-gray-100 pt-8">
						<h3
							class="text-2xl font-semibold text-gray-800 mb-4 flex items-center">
							<span class="w-3 h-3 bg-primary-400 rounded-full mr-3 animate-pulse-slow"></span>
							Job Description
						</h3>
						<p class="text-gray-600 mb-6 leading-relaxed">We are seeking a
							talented Senior Frontend Developer to join our growing team. You
							will be responsible for developing and maintaining high-quality
							web applications using modern JavaScript frameworks and
							collaborating with cross-functional teams to deliver exceptional
							user experiences.</p>

						<h4
							class="text-xl font-semibold text-gray-800 mt-8 mb-4 flex items-center">
							<span class="w-2 h-2 bg-primary-300 rounded-full mr-3"></span>
							Responsibilities
						</h4>
						<ul class="text-gray-600 space-y-3 mb-8">
							<li class="flex items-start transition hover:translate-x-1">
								<i
								class="fas fa-check text-primary-500 mt-1 mr-3 text-sm"></i> <span>Develop
									new user-facing features using React.js and Next.js</span>
							</li>
							<li class="flex items-start transition hover:translate-x-1">
								<i
								class="fas fa-check text-primary-500 mt-1 mr-3 text-sm"></i> <span>Build
									reusable components and front-end libraries for future use</span>
							</li>
							<li class="flex items-start transition hover:translate-x-1">
								<i
								class="fas fa-check text-primary-500 mt-1 mr-3 text-sm"></i> <span>Translate
									designs and wireframes into high-quality code</span>
							</li>
							<li class="flex items-start transition hover:translate-x-1">
								<i
								class="fas fa-check text-primary-500 mt-1 mr-3 text-sm"></i> <span>Optimize
									components for maximum performance across devices and browsers</span>
							</li>
							<li class="flex items-start transition hover:translate-x-1">
								<i
								class="fas fa-check text-primary-500 mt-1 mr-3 text-sm"></i> <span>Collaborate
									with back-end developers and web designers to improve usability</span>
							</li>
						</ul>

						<h4
							class="text-xl font-semibold text-gray-800 mt-8 mb-4 flex items-center">
							<span class="w-2 h-2 bg-primary-300 rounded-full mr-3"></span>
							Requirements
						</h4>
						<ul class="text-gray-600 space-y-3">
							<li class="flex items-start transition hover:translate-x-1">
								<i
								class="fas fa-star text-accent-400 mt-1 mr-3 text-sm"></i> <span>5+
									years of experience in frontend development with modern
									JavaScript frameworks</span>
							</li>
							<li class="flex items-start transition hover:translate-x-1">
								<i
								class="fas fa-star text-accent-400 mt-1 mr-3 text-sm"></i> <span>Strong
									proficiency in JavaScript, including DOM manipulation and the
									JavaScript object model</span>
							</li>
							<li class="flex items-start transition hover:translate-x-1">
								<i
								class="fas fa-star text-accent-400 mt-1 mr-3 text-sm"></i> <span>Thorough
									understanding of React.js and its core principles</span>
							</li>
							<li class="flex items-start transition hover:translate-x-1">
								<i
								class="fas fa-star text-accent-400 mt-1 mr-3 text-sm"></i> <span>Experience
									with popular React.js workflows (such as Redux or Context API)</span>
							</li>
							<li class="flex items-start transition hover:translate-x-1">
								<i
								class="fas fa-star text-accent-400 mt-1 mr-3 text-sm"></i> <span>Familiarity
									with newer specifications of ECMAScript</span>
							</li>
						</ul>
					</div>
				</div>

				<!-- Company Culture Section -->
				<div class="bg-white rounded-2xl shadow-soft p-8 card-hover animate-on-scroll">
					<h3 class="text-2xl font-semibold text-gray-800 mb-6">Our
						Culture & Benefits</h3>
					<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
						<div class="flex items-start transition hover:scale-105">
							<div
								class="flex-shrink-0 w-12 h-12 rounded-xl bg-primary-50 flex items-center justify-center text-primary-600 mr-4">
								<i class="fas fa-heart text-xl"></i>
							</div>
							<div>
								<h4 class="font-semibold text-gray-800 mb-1">Health &
									Wellness</h4>
								<p class="text-gray-600 text-sm">Comprehensive medical,
									dental, and vision insurance for you and your family.</p>
							</div>
						</div>
						<div class="flex items-start transition hover:scale-105">
							<div
								class="flex-shrink-0 w-12 h-12 rounded-xl bg-accent-50 flex items-center justify-center text-accent-600 mr-4">
								<i class="fas fa-home text-xl"></i>
							</div>
							<div>
								<h4 class="font-semibold text-gray-800 mb-1">Remote Work</h4>
								<p class="text-gray-600 text-sm">Flexible remote work
									options and co-working space allowances.</p>
							</div>
						</div>
						<div class="flex items-start transition hover:scale-105">
							<div
								class="flex-shrink-0 w-12 h-12 rounded-xl bg-primary-50 flex items-center justify-center text-primary-600 mr-4">
								<i class="fas fa-graduation-cap text-xl"></i>
							</div>
							<div>
								<h4 class="font-semibold text-gray-800 mb-1">Learning &
									Development</h4>
								<p class="text-gray-600 text-sm">Annual budget for
									conferences, courses, and professional development.</p>
							</div>
						</div>
						<div class="flex items-start transition hover:scale-105">
							<div
								class="flex-shrink-0 w-12 h-12 rounded-xl bg-accent-50 flex items-center justify-center text-accent-600 mr-4">
								<i class="fas fa-utensils text-xl"></i>
							</div>
							<div>
								<h4 class="font-semibold text-gray-800 mb-1">Food & Snacks</h4>
								<p class="text-gray-600 text-sm">Well-stocked kitchen with
									healthy snacks and beverages.</p>
							</div>
						</div>
					</div>
				</div>
			</div>

			<!-- Application Form Section -->
			<div class="lg:w-1/3">
				<div
					class="bg-white rounded-2xl shadow-medium p-8 sticky top-8 card-hover animate-on-scroll">
					<div class="text-center mb-8">
						<div
							class="w-16 h-16 bg-gradient-to-r from-primary-400 to-accent-400 rounded-2xl flex items-center justify-center text-white text-2xl mx-auto mb-4 shadow-glow">
							<i class="fas fa-paper-plane"></i>
						</div>
						<h2 class="text-2xl font-bold text-gray-800">Apply for this
							Position</h2>
						<p class="text-gray-600 mt-2">Fill out the form below to
							submit your application</p>
					</div>

					<form class="space-y-6" id="application-form">
						<div>
							<label class="block text-gray-700 text-sm font-medium mb-2"
								for="full-name"> Full Name * </label>
							<div class="relative">
								<input
									class="w-full px-4 py-3 border border-gray-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent transition duration-200"
									id="full-name" type="text" placeholder="John Doe" required>
								<div class="absolute inset-y-0 right-0 flex items-center pr-3">
									<i class="fas fa-user text-gray-400"></i>
								</div>
							</div>
						</div>

						<div>
							<label class="block text-gray-700 text-sm font-medium mb-2"
								for="email"> Email Address * </label>
							<div class="relative">
								<input
									class="w-full px-4 py-3 border border-gray-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent transition duration-200"
									id="email" type="email" placeholder="john.doe@example.com"
									required>
								<div class="absolute inset-y-0 right-0 flex items-center pr-3">
									<i class="fas fa-envelope text-gray-400"></i>
								</div>
							</div>
						</div>

						<div>
							<label class="block text-gray-700 text-sm font-medium mb-2"
								for="phone"> Phone Number </label>
							<div class="relative">
								<input
									class="w-full px-4 py-3 border border-gray-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent transition duration-200"
									id="phone" type="tel" placeholder="(123) 456-7890">
								<div class="absolute inset-y-0 right-0 flex items-center pr-3">
									<i class="fas fa-phone text-gray-400"></i>
								</div>
							</div>
						</div>

						<div>
							<label class="block text-gray-700 text-sm font-medium mb-2"
								for="location"> Current Location </label>
							<div class="relative">
								<input
									class="w-full px-4 py-3 border border-gray-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent transition duration-200"
									id="location" type="text" placeholder="City, Country">
								<div class="absolute inset-y-0 right-0 flex items-center pr-3">
									<i class="fas fa-map-marker-alt text-gray-400"></i>
								</div>
							</div>
						</div>

						<div>
							<label class="block text-gray-700 text-sm font-medium mb-2"
								for="linkedin"> LinkedIn Profile </label>
							<div class="relative">
								<input
									class="w-full px-4 py-3 border border-gray-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent transition duration-200"
									id="linkedin" type="url"
									placeholder="https://linkedin.com/in/yourprofile">
								<div class="absolute inset-y-0 right-0 flex items-center pr-3">
									<i class="fab fa-linkedin text-gray-400"></i>
								</div>
							</div>
						</div>

						<div>
							<label class="block text-gray-700 text-sm font-medium mb-2"
								for="resume"> Upload Resume * </label>
							<div
								class="file-upload-area flex items-center justify-center w-full border-2 border-dashed border-gray-300 rounded-xl cursor-pointer hover:bg-gray-50 transition duration-200 p-6 text-center"
								id="upload-area">
								<div class="flex flex-col items-center justify-center">
									<i class="fas fa-cloud-upload-alt text-3xl text-gray-400 mb-2"></i>
									<p class="text-sm text-gray-600 font-medium">Click to
										upload or drag and drop</p>
									<p class="text-xs text-gray-400 mt-1">PDF, DOC, DOCX (Max.
										5MB)</p>
								</div>
								<input id="resume" type="file" class="hidden"
									accept=".pdf,.doc,.docx" required>
							</div>
							<div class="progress-bar mt-2 hidden" id="progress-container">
								<div class="progress-fill" id="progress-fill" style="width: 0%"></div>
							</div>
						</div>

						<div>
							<label class="block text-gray-700 text-sm font-medium mb-2"
								for="cover-letter"> Cover Letter </label>
							<textarea
								class="w-full px-4 py-3 border border-gray-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent transition duration-200"
								id="cover-letter" rows="4"
								placeholder="Tell us why you're interested in this position and what makes you a great fit..."></textarea>
						</div>

						<div class="flex items-start">
							<input id="agree-terms" type="checkbox"
								class="h-4 w-4 text-primary-600 focus:ring-primary-500 border-gray-300 rounded mt-1 transition"
								required> <label for="agree-terms"
								class="ml-3 block text-sm text-gray-700"> I agree to the
								<a href="#"
								class="text-primary-600 hover:text-primary-800 font-medium transition">privacy
									policy</a> and <a href="#"
								class="text-primary-600 hover:text-primary-800 font-medium transition">terms
									of service</a>
							</label>
						</div>

						<button type="submit"
							class="w-full bg-gradient-to-r from-primary-500 to-accent-500 hover:from-primary-600 hover:to-accent-600 text-white font-medium py-3 px-4 rounded-xl transition duration-200 flex items-center justify-center shadow-md hover:shadow-lg transform hover:-translate-y-0.5">
							<i class="fas fa-paper-plane mr-2"></i> Submit Application
						</button>
					</form>
				</div>
			</div>
		</div>
	</div>

	<!-- Success Modal -->
	<div id="success-modal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 hidden">
		<div class="bg-white rounded-2xl p-8 max-w-md w-full mx-4 animate-bounce-in">
			<div class="text-center">
				<svg class="checkmark mx-auto mb-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 52 52">
					<circle class="checkmark__circle" cx="26" cy="26" r="25" fill="none"/>
					<path class="checkmark__check" fill="none" d="M14.1 27.2l7.1 7.2 16.7-16.8"/>
				</svg>
				<h3 class="text-2xl font-bold text-gray-800 mb-2">Application Submitted!</h3>
				<p class="text-gray-600 mb-6">Your application has been successfully submitted. We'll review it and get back to you soon.</p>
				<button id="close-modal" class="bg-primary-500 text-white font-medium py-2 px-6 rounded-lg hover:bg-primary-600 transition">
					Continue
				</button>
			</div>
		</div>
	</div>

	<!-- Footer -->
	<footer class="bg-white border-t border-gray-100 py-8 mt-12">
		<div class="container mx-auto px-4">
			<div class="flex flex-col md:flex-row justify-between items-center">
				<div class="mb-4 md:mb-0">
					<h3 class="text-xl font-bold text-gray-800">TechVision Inc.</h3>
					<p class="text-gray-600 mt-2">Building the future, one line of
						code at a time.</p>
				</div>
				<div class="flex space-x-6">
					<a href="#"
						class="text-gray-500 hover:text-primary-600 transition duration-200 transform hover:-translate-y-1">
						<i class="fab fa-linkedin text-xl"></i>
					</a> <a href="#"
						class="text-gray-500 hover:text-primary-600 transition duration-200 transform hover:-translate-y-1">
						<i class="fab fa-twitter text-xl"></i>
					</a> <a href="#"
						class="text-gray-500 hover:text-primary-600 transition duration-200 transform hover:-translate-y-1">
						<i class="fab fa-github text-xl"></i>
					</a>
				</div>
			</div>
			<div
				class="border-t border-gray-200 mt-6 pt-6 text-center text-gray-500 text-sm">
				<p>&copy; 2023 TechVision Inc. All rights reserved.</p>
			</div>
		</div>
	</footer>

	<script>
        // File upload functionality
        const uploadArea = document.getElementById('upload-area');
        const fileInput = document.getElementById('resume');
        const progressContainer = document.getElementById('progress-container');
        const progressFill = document.getElementById('progress-fill');
        
        uploadArea.addEventListener('click', () => {
            fileInput.click();
        });
        
        uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            uploadArea.classList.add('dragover');
        });
        
        uploadArea.addEventListener('dragleave', () => {
            uploadArea.classList.remove('dragover');
        });
        
        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            uploadArea.classList.remove('dragover');
            
            if (e.dataTransfer.files.length) {
                fileInput.files = e.dataTransfer.files;
                updateFileDisplay();
            }
        });
        
        fileInput.addEventListener('change', updateFileDisplay);
        
        function updateFileDisplay() {
            const file = fileInput.files[0];
            if (file) {
                // Check file size (5MB max)
                if (file.size > 5 * 1024 * 1024) {
                    alert('File size exceeds 5MB limit. Please choose a smaller file.');
                    fileInput.value = '';
                    return;
                }
                
                // Show file name
                uploadArea.innerHTML = `
                    <div class="flex flex-col items-center justify-center">
                        <i class="fas fa-file text-2xl text-primary-500 mb-2"></i>
                        <p class="text-sm font-medium text-gray-700">${file.name}</p>
                        <p class="text-xs text-gray-500 mt-1">Click to change file</p>
                    </div>
                `;
                
                // Simulate upload progress
                progressContainer.classList.remove('hidden');
                let progress = 0;
                const interval = setInterval(() => {
                    progress += Math.random() * 10;
                    if (progress >= 100) {
                        progress = 100;
                        clearInterval(interval);
                    }
                    progressFill.style.width = `${progress}%`;
                }, 200);
            }
        }
        
        // Form submission
        document.getElementById('application-form').addEventListener('submit', (e) => {
            e.preventDefault();
            
            // Simple validation
            const requiredFields = document.querySelectorAll('#application-form [required]');
            let valid = true;
            
            requiredFields.forEach(field => {
                if (!field.value.trim()) {
                    valid = false;
                    field.classList.add('border-red-500');
                } else {
                    field.classList.remove('border-red-500');
                }
            });
            
            if (valid) {
                // Show success modal
                document.getElementById('success-modal').classList.remove('hidden');
            } else {
                alert('Please fill in all required fields.');
            }
        });
        
        // Close modal
        document.getElementById('close-modal').addEventListener('click', () => {
            document.getElementById('success-modal').classList.add('hidden');
        });
        
        // Scroll animation
        function checkScroll() {
            const elements = document.querySelectorAll('.animate-on-scroll');
            
            elements.forEach(element => {
                const elementTop = element.getBoundingClientRect().top;
                const elementVisible = 150;
                
                if (elementTop < window.innerHeight - elementVisible) {
                    element.classList.add('visible');
                }
            });
        }
        
        window.addEventListener('scroll', checkScroll);
        // Initial check
        checkScroll();
    </script>
</body>
</html>