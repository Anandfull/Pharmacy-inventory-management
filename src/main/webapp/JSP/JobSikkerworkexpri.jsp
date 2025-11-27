<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Work Experience - JobPortal</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .fade-in {
            animation: fadeIn 0.5s ease-in;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .skill-tag {
            transition: all 0.2s ease;
        }
        .skill-tag:hover {
            transform: scale(1.05);
        }
    </style>
</head>
<body class="bg-gray-50 min-h-screen">
    <!-- Navigation Header -->
    <header class="bg-white shadow-sm border-b border-gray-100">
        <div class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
            <a href="Home.jsp" class="flex items-center space-x-2">
                <div class="w-10 h-10 rounded-full bg-purple-100 flex items-center justify-center">
                    <i class="fas fa-briefcase text-purple-600 text-xl"></i>
                </div>
                <h1 class="text-2xl font-bold text-gray-800">JobPortal</h1>
            </a>
            <nav class="flex space-x-6 text-gray-600 text-lg">
                <a href="profile.html" class="font-semibold text-purple-600">Profile</a>
                <div class="relative group">
                    <button class="flex items-center space-x-1 hover:text-purple-600">
                        <i class="fas fa-user-circle"></i>
                        <span>John Doe</span>
                    </button>
                </div>
            </nav>
        </div>
    </header>

    <!-- Main Content -->
    <div class="max-w-6xl mx-auto px-6 py-8">
        <!-- Page Header -->
        <div class="mb-8">
            <h1 class="text-3xl font-bold text-gray-800 mb-2">Work Experience</h1>
            <p class="text-gray-600">Manage your professional work experience and showcase your career journey</p>
        </div>

        <!-- Work Experience Section -->
        <section id="experience" class="bg-white rounded-xl shadow-sm p-6 mb-6 fade-in">
            <div class="flex justify-between items-center mb-6">
                <h2 class="text-2xl font-bold text-gray-800">Work Experience</h2>
                <button onclick="openExperienceModal()" class="bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition flex items-center gap-2">
                    <i class="fas fa-plus"></i>
                    <span>Add Experience</span>
                </button>
            </div>
            
            <!-- Dynamic Experience List -->
            <div class="space-y-6" id="experience-list">
                <!-- Experience items will be dynamically loaded here -->
            </div>

            <!-- Empty State -->
            <div id="empty-state" class="text-center py-12 hidden">
                <div class="w-24 h-24 bg-gray-100 rounded-full flex items-center justify-center mx-auto mb-4">
                    <i class="fas fa-briefcase text-gray-400 text-3xl"></i>
                </div>
                <h3 class="text-xl font-semibold text-gray-600 mb-2">No work experience added yet</h3>
                <p class="text-gray-500 mb-6">Start building your professional profile by adding your first work experience.</p>
                <button onclick="openExperienceModal()" class="bg-purple-600 text-white px-6 py-3 rounded-lg hover:bg-purple-700 transition font-semibold">
                    Add Your First Experience
                </button>
            </div>
        </section>
    </div>

    <!-- Add/Edit Experience Modal -->
    <div id="experience-modal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 hidden z-50">
        <div class="bg-white rounded-2xl shadow-xl w-full max-w-2xl max-h-[90vh] overflow-y-auto">
            <div class="p-6 border-b border-gray-200">
                <div class="flex justify-between items-center">
                    <h3 class="text-2xl font-bold text-gray-800" id="modal-title">Add Work Experience</h3>
                    <button onclick="closeExperienceModal()" class="text-gray-400 hover:text-gray-600">
                        <i class="fas fa-times text-2xl"></i>
                    </button>
                </div>
            </div>
            
            <form id="experience-form" class="p-6 space-y-6">
                <input type="hidden" id="experience-id" name="experience_id">
                
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label for="job-title" class="block text-sm font-medium text-gray-700 mb-2">Job Title *</label>
                        <input type="text" id="job-title" name="job_title" required
                               class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent transition"
                               placeholder="e.g., Senior Software Engineer">
                    </div>
                    
                    <div>
                        <label for="company-name" class="block text-sm font-medium text-gray-700 mb-2">Company *</label>
                        <input type="text" id="company-name" name="company_name" required
                               class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent transition"
                               placeholder="e.g., TechCorp Inc.">
                    </div>
                </div>
                
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label for="location" class="block text-sm font-medium text-gray-700 mb-2">Location</label>
                        <input type="text" id="location" name="location"
                               class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent transition"
                               placeholder="e.g., San Francisco, CA">
                    </div>
                    
                    <div class="grid grid-cols-2 gap-4">
                        <div>
                            <label for="start-date" class="block text-sm font-medium text-gray-700 mb-2">Start Date *</label>
                            <input type="month" id="start-date" name="start_date" required
                                   class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent transition">
                        </div>
                        
                        <div>
                            <label for="end-date" class="block text-sm font-medium text-gray-700 mb-2">End Date</label>
                            <input type="month" id="end-date" name="end_date"
                                   class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent transition">
                        </div>
                    </div>
                </div>
                
                <div class="flex items-center">
                    <input type="checkbox" id="is-current" name="is_current" 
                           class="h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded"
                           onchange="toggleEndDate()">
                    <label for="is-current" class="ml-2 block text-sm text-gray-700">
                        I currently work here
                    </label>
                </div>
                
                <div>
                    <label for="description" class="block text-sm font-medium text-gray-700 mb-2">Description</label>
                    <textarea id="description" name="description" rows="4"
                              class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent transition"
                              placeholder="Describe your responsibilities and achievements..."></textarea>
                </div>
                
                <div>
                    <label for="skills" class="block text-sm font-medium text-gray-700 mb-2">Skills Used</label>
                    <input type="text" id="skills" name="skills"
                           class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent transition"
                           placeholder="e.g., React, Node.js, AWS (separate with commas)">
                    <p class="text-sm text-gray-500 mt-1">Separate multiple skills with commas</p>
                </div>
                
                <div class="flex justify-end space-x-4 pt-4">
                    <button type="button" onclick="closeExperienceModal()" 
                            class="px-6 py-3 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition font-medium">
                        Cancel
                    </button>
                    <button type="submit" 
                            class="px-6 py-3 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition font-medium">
                        Save Experience
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        // Sample data - In real application, this would come from your JSP/backend
       

        // Initialize the page
        document.addEventListener('DOMContentLoaded', function() {
            loadExperiences();
        });

        // Load experiences into the page
        function loadExperiences() {
            const experienceList = document.getElementById('experience-list');
            const emptyState = document.getElementById('empty-state');
            
            // Clear existing content
            experienceList.innerHTML = '';
            
            if (sampleExperiences.length === 0) {
                emptyState.classList.remove('hidden');
                experienceList.classList.add('hidden');
                return;
            }
            
            emptyState.classList.add('hidden');
            experienceList.classList.remove('hidden');
            
            sampleExperiences.forEach(exp => {
                const experienceElement = createExperienceElement(exp);
                experienceList.appendChild(experienceElement);
            });
        }

        // Create HTML for a single experience
        function createExperienceElement(experience) {
            const startDate = formatDate(experience.start_date);
            const endDate = experience.is_current ? 'Present' : formatDate(experience.end_date);
            const borderColor = experience.is_current ? 'border-purple-500' : 'border-blue-500';
            
            return `
                <div class="border-l-4 ${borderColor} pl-6 py-4 fade-in hover:bg-gray-50 rounded-r-lg transition">
                    <div class="flex justify-between items-start">
                        <div class="flex-1">
                            <h3 class="text-xl font-semibold text-gray-800">${experience.job_title}</h3>
                            <p class="text-gray-600 text-lg">${experience.company_name}</p>
                            <p class="text-gray-500 text-sm mt-1">${startDate} - ${endDate} • ${experience.location}</p>
                            <p class="text-gray-700 mt-3 leading-relaxed">${experience.description}</p>
                            ${experience.skills && experience.skills.length > 0 ? `
                                <div class="flex flex-wrap gap-2 mt-3">
                                    ${experience.skills.map(skill => 
                                        `<span class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-sm skill-tag">${skill}</span>`
                                    ).join('')}
                                </div>
                            ` : ''}
                        </div>
                        <div class="flex space-x-2 ml-4">
                            <button onclick="editExperience(${experience.id})" 
                                    class="text-blue-600 hover:text-blue-800 transition p-2 rounded-lg hover:bg-blue-50"
                                    title="Edit">
                                <i class="fas fa-edit"></i>
                            </button>
                            <button onclick="deleteExperience(${experience.id})" 
                                    class="text-red-600 hover:text-red-800 transition p-2 rounded-lg hover:bg-red-50"
                                    title="Delete">
                                <i class="fas fa-trash"></i>
                            </button>
                        </div>
                    </div>
                    ${experience.is_current ? `
                        <div class="mt-3">
                            <span class="bg-green-100 text-green-800 px-3 py-1 rounded-full text-sm font-medium">
                                <i class="fas fa-circle text-green-500 mr-1 text-xs"></i>
                                Current Position
                            </span>
                        </div>
                    ` : ''}
                </div>
            `;
        }

        // Format date from YYYY-MM to Month YYYY
        function formatDate(dateString) {
            if (!dateString) return 'Present';
            const date = new Date(dateString + '-01');
            return date.toLocaleDateString('en-US', { month: 'short', year: 'numeric' });
        }

        // Modal functions
        function openExperienceModal(experience = null) {
            const modal = document.getElementById('experience-modal');
            const title = document.getElementById('modal-title');
            const form = document.getElementById('experience-form');
            
            if (experience) {
                title.textContent = 'Edit Work Experience';
                populateForm(experience);
            } else {
                title.textContent = 'Add Work Experience';
                form.reset();
                document.getElementById('experience-id').value = '';
                document.getElementById('is-current').checked = false;
                toggleEndDate();
            }
            
            modal.classList.remove('hidden');
        }

        function closeExperienceModal() {
            document.getElementById('experience-modal').classList.add('hidden');
        }

        function toggleEndDate() {
            const isCurrent = document.getElementById('is-current').checked;
            const endDate = document.getElementById('end-date');
            
            if (isCurrent) {
                endDate.disabled = true;
                endDate.value = '';
            } else {
                endDate.disabled = false;
            }
        }

        function populateForm(experience) {
            document.getElementById('experience-id').value = experience.id;
            document.getElementById('job-title').value = experience.job_title;
            document.getElementById('company-name').value = experience.company_name;
            document.getElementById('location').value = experience.location;
            document.getElementById('start-date').value = experience.start_date;
            document.getElementById('end-date').value = experience.end_date || '';
            document.getElementById('is-current').checked = experience.is_current;
            document.getElementById('description').value = experience.description;
            document.getElementById('skills').value = experience.skills ? experience.skills.join(', ') : '';
            
            toggleEndDate();
        }

        // Form submission
        document.getElementById('experience-form').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const formData = new FormData(this);
            const experience = {
                id: formData.get('experience_id') || Date.now(),
                job_title: formData.get('job_title'),
                company_name: formData.get('company_name'),
                location: formData.get('location'),
                start_date: formData.get('start_date'),
                end_date: formData.get('end_date'),
                is_current: formData.get('is_current') === 'on',
                description: formData.get('description'),
                skills: formData.get('skills') ? formData.get('skills').split(',').map(s => s.trim()) : []
            };
            
            // In real application, send to backend via AJAX
            console.log('Saving experience:', experience);
            
            // Simulate save operation
            setTimeout(() => {
                closeExperienceModal();
                alert('Experience saved successfully!');
                // Reload experiences
                loadExperiences();
            }, 500);
        });

        // Edit experience
        function editExperience(id) {
            const experience = sampleExperiences.find(exp => exp.id === id);
            if (experience) {
                openExperienceModal(experience);
            }
        }

        // Delete experience
        function deleteExperience(id) {
            if (confirm('Are you sure you want to delete this experience?')) {
                // In real application, send delete request to backend
                console.log('Deleting experience:', id);
                
                // Simulate delete operation
                setTimeout(() => {
                    alert('Experience deleted successfully!');
                    // Reload experiences
                    loadExperiences();
                }, 500);
            }
        }

        // Close modal when clicking outside
        document.getElementById('experience-modal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeExperienceModal();
            }
        });
    </script>
</body>
</html>