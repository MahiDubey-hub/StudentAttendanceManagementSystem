<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="java.sql.*, java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h2>Attendance in <%= request.getParameter("CourseCode") %> Student with ID <%= request.getParameter("id") %> of </h2>
	<table border="1">
		<tr>
		<th>Date</th>
		<th>Status</th>
		</tr>
	
	<%
	String enrollNo = request.getParameter("id");
	String courseCode = request.getParameter("CourseCode");
	
	 
    
    
    String url = "jdbc:mysql://localhost:3306/iet";
    String username = "root";
    String password = "0202";

    double totalDays,presentDays;
    totalDays = presentDays = 0;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, username, password);

        // Fetch students from the selected class
        String query = "SELECT date, status from attendance where student_Id = ? and course_code = ?";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, enrollNo);
        ps.setString(2,courseCode);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {%>
            <tr>
            	<td><%=rs.getString("date") %></td>
            	<td><%=rs.getString("status") %></td>
            </tr>
        <%} %>
<%
        rs.close();
        ps.close();
        
        String query2 = "SELECT count(*) from attendance where student_Id = ? and course_code = ? ";
        PreparedStatement psTotal = con.prepareStatement(query2);
        psTotal.setString(1, enrollNo);
        psTotal.setString(2,courseCode);
        ResultSet rsTotal = psTotal.executeQuery();
        rsTotal.next();
        totalDays = rsTotal.getInt(1);
        
        rsTotal.close();
        psTotal.close();
        

        String query3 = "SELECT count(*) from attendance where student_Id = ? and course_code = ? and status=? ";
        PreparedStatement psPresent = con.prepareStatement(query3);
        psPresent.setString(1, enrollNo);
        psPresent.setString(2,courseCode);
        psPresent.setString(3,"Present");
        ResultSet rsPresent = psPresent.executeQuery();
        rsPresent.next();
        presentDays = rsPresent.getInt(1);
        
        rsPresent.close();
        psPresent.close();
        
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
    double percentage = totalDays>0?(presentDays/totalDays)*100.0:0; 
	%>
	</table>
	 
	<h3>Attendance Percentage: <%= String.format("%.2f", percentage) %> %</h3>
	
	
</body>
</html>