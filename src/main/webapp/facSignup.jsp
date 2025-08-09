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
<form action="facSignup">
	 <p>Enter Faculty ID : </p> <input type="text" name="id">
	 <p>Enter Faculty Name : </p> <input type="text" name="name">
	 <p>Enter Password : </p><input type="password" name="password">
	 <br><br>
	 <input type="submit" value="Proceed">
  </form>
</body>
</html>