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
		<option value="">Select City</option>

		<%
		String stateidsrt = request.getParameter("id");

		try {
			int stateId = Integer.parseInt(stateidsrt);

			CountryDAO db = new CountryDAO();
			ResultSet rs = db.getCitiesByStateId(stateId);

			while (rs.next()) {
				out.println("<option value='" + rs.getString("city_id") + "'>");
				out.println(rs.getString("city_name"));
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
	<select id="cityDropdown" name="city">
		<option value="">Select State</option>
	</select>


	
</body>
</html>
