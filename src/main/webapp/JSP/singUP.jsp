<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<%@ page import="java.time.LocalDate"%>
<%@ page import="java.time.format.DateTimeFormatter"%>
<%@ page import="dao.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JobPortal - Registration</title>
</head>
<body>

<%
String accountType = request.getParameter("accountType");

if (accountType != null) {

    String firstName = request.getParameter("firstName");
    String lastName = request.getParameter("lastName");
    String gender = request.getParameter("gender");
    String email = request.getParameter("email");
    String dob = request.getParameter("dob");
    String phone = request.getParameter("phone");
    String password = request.getParameter("password");

    try {
        
        DbconnSingUP db = new DbconnSingUP();

        // Insert into users table → returns generated user_id
        int userId = db.insertUser(email, password, accountType);

        if (userId <= 0) {
            out.println("<script>alert('User creation failed'); window.location='signup.jsp';</script>");
            return;
        }

        // Insert user profile with user_id
        int profile = db.insertUserProfile(userId, firstName, lastName, phone, dob, gender);

        if (profile > 0) {
            out.println("<script>window.location='Home.jsp';</script>");
        } else {
            out.println("<script>alert('Profile creation failed'); window.location='signup.jsp';</script>");
        }

    } catch(Exception e){
        e.printStackTrace();
        out.println("<script>alert('Error: " + e.getMessage() + "');</script>");
    }
}
%>


</body>
</html>