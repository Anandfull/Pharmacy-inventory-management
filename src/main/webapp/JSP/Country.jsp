<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, dao.CountryDAO"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Country → State Dynamic Dropdown</title>



</head>
<body>

	<h2>Select Country & State</h2>

	<!-- COUNTRY DROPDOWN -->
	<select id="country" name="country" onchange="loadStates()">
		<option value="">Select State</option>

		<%
		String stateIdParam = request.getParameter("id");

		try {
			int countryId = Integer.parseInt(stateIdParam);

			CountryDAO db = new CountryDAO();
			ResultSet rs = db.getCitiesByCountryId(countryId);

			while (rs.next()) {
				out.println("<option value='" + rs.getString("state_id") + "'>");
				out.println(rs.getString("state_name"));
				out.println("</option>");
			}

		} catch (Exception e) {
			out.println("Error: " + e.getMessage());
		}
		%>
	</select>

	<br>
	<br>

	<!-- STATE DROPDOWN -->
	<select id="stateDropdown" name="state">
		<option value="">Select State</option>
	</select>


	
</body>
</html>
