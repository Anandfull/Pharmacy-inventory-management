<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="dao.*"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Educational Institution</title>
</head>
<body>

	<%
	String institutionName = request.getParameter("instituteName");

	if (institutionName != null) {

		
		String institutionType = request.getParameter("institutionType");
		String countryId = request.getParameter("country");
		String stateId = request.getParameter("state");
		String cityId = request.getParameter("city");
		String websiteUrl = request.getParameter("websiteUrl");

		try {

			EducationalInstitutionDAO dao = new EducationalInstitutionDAO();

			dao.addInstitution(institutionName, institutionType, Integer.parseInt(countryId), websiteUrl,Integer.parseInt(stateId),
			Integer.parseInt(cityId));

			out.println("<script>");
			out.println("alert('Institution Added Successfully');");
			out.println("window.location='HTML/Home.html';");
			out.println("</script>");

		} catch (Exception e) {
			e.printStackTrace();
			out.println("<script>");
			out.println("alert('Error: " + e.getMessage() + "');");
			out.println("window.location='HTML/Home.html';");
			out.println("</script>");
		}
	}
	%>

</body>
</html>
