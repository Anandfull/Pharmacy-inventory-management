<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="dao.*"%>
<%@ page import="java.sql.*"%>
<%@ page import="java.text.SimpleDateFormat"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Process Job Posting</title>
</head>
<body>

	<%
	request.setCharacterEncoding("UTF-8");

	// Read form parameters safely
	String companyIdStr = request.getParameter("companyId");
	String postedByEmployer = request.getParameter("postByEmployer");
	String jobTitle = request.getParameter("jobTitle");
	String jobDescription = request.getParameter("jobDescription");
	String category = request.getParameter("category");
	String type = request.getParameter("jobType");
	String arrangement = request.getParameter("arrangementType");
	String experienceLevel = request.getParameter("experienceLevel");

	String cityIdStr = request.getParameter("city");
	String countryIdStr = request.getParameter("country");
	String stateIdStr = request.getParameter("state");

	String minSalaryStr = request.getParameter("minSalary");
	String maxSalaryStr = request.getParameter("maxSalary");
	//String salaryCurrency = request.getParameter("salaryCurrency");
	//String isSalaryVisibleStr = request.getParameter("salaryNegotiable");

	String minExperienceStr = request.getParameter("minExperience");
	String maxExperienceStr = request.getParameter("maxExperience");

	String vacanciesCountStr = request.getParameter("vacanciesCount");
	String applicationDeadlineStr = request.getParameter("applicationDeadline");

	// Basic validation
	if (companyIdStr == null || companyIdStr.isEmpty() || jobTitle == null || jobTitle.isEmpty()) {

		out.println("<script>alert('Required fields missing!'); window.location='addJob.jsp';</script>");
		return;
	}

	try {
		// Conversions
		int companyId = Integer.parseInt(companyIdStr);
		int cityId = Integer.parseInt(cityIdStr);
		int countryId = Integer.parseInt(countryIdStr);
		int stateId = Integer.parseInt(stateIdStr);

		int vacanciesCount = Integer.parseInt(vacanciesCountStr);

		int minExperienceYears = Integer.parseInt(minExperienceStr);
		int maxExperienceYears = Integer.parseInt(maxExperienceStr);

		Double minSalary = (minSalaryStr != null && !minSalaryStr.isEmpty()) ? Double.valueOf(minSalaryStr) : null;
		Double maxSalary = (maxSalaryStr != null && !maxSalaryStr.isEmpty()) ? Double.valueOf(maxSalaryStr) : null;

		// Parse date
		java.sql.Date applicationDeadline = null;
		if (applicationDeadlineStr != null && !applicationDeadlineStr.isEmpty()) {
			applicationDeadline = java.sql.Date.valueOf(applicationDeadlineStr);
		}

		// Call DAO
		JobDAO jobDao = new JobDAO();

		int result = jobDao.addJob(companyId, postedByEmployer, jobTitle, jobDescription, category, type, arrangement,
		experienceLevel, cityId, minSalary, maxSalary, minExperienceYears, maxExperienceYears, applicationDeadline,
		vacanciesCount, true, countryId, stateId);

		if (result > 0) {
	%>
	<script>
		alert('Job added successfully!');
		window.location = 'Home.jsp';
	</script>
	<%
	} else {
	%>
	<script>
		alert('Failed to add job.');
		window.location = 'addJob.jsp';
	</script>
	<%
	}

	} catch (Exception e) {
	e.printStackTrace();
	%>
	<script>
		alert('Error: Invalid input or server error.');
		window.location = 'addJob.jsp';
	</script>
	<%
	}
	%>

</body>
</html>
