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
  <form action="facLogin">
	 <p>Enter Faculty ID : </p> <input type="text" name="id">
	 <p>Enter Password : </p><input type="password" name="password">
	 <br><br>
	 <input type="submit" value="Proceed">
  </form>
  <br>
  <br>
  NEW FACULTY SIGN UP HERE
  <br>
  <form action="facSignup.jsp">
  	<input type="submit" value="Sign up">
  </form>
</body>
</html>