<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

 <form action="studentPageAfterLogin.jsp" method="post">
	 <p>Enter Enrollment Number : </p> <input type="text" name="id">
	 <br><br>
	 <p>Enter Course Code : </p> <input type="text" name="CourseCode">
	 <br><br>
	 <input type="submit" value="Proceed">
  </form>
</body>
</html>
