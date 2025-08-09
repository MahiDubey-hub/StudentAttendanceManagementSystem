<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>

<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="Model.Faculty" %>   

<% 
	//Retrieve faculty object from session
	HttpSession sessionFac = request.getSession(false);
	Faculty fac = (Faculty)sessionFac.getAttribute("facobj");
	
	// Redirect to login if session is null (not logged in)
	if(fac==null){
		response.sendRedirect("faculty.jsp");
		return;
	}
	
	String facId = fac.getId();
	
	//Database Connection details
	String url = "jdbc:mysql://localhost:3306/iet";
    String username = "root";
    String password = "0202";
    
    List<String> courses = new ArrayList<>();
    List<String> classes = new ArrayList<>();
    try{
    	Class.forName("com.mysql.cj.jdbc.Driver");
		Connection con = DriverManager.getConnection(url,username,password);
		String query = "select distinct course_code from course where faculty_id = ?";		
		PreparedStatement ps = con.prepareStatement(query);
		ps.setString(1, facId);
		ResultSet rs = ps.executeQuery();
		while(rs.next()){
			courses.add(rs.getString("Course_code"));
		}
		rs.close();
		ps.close();
		
		// Fetching classes assigned to faculty
        String classQuery = "SELECT DISTINCT Class_ID FROM Attendance WHERE Faculty_ID = ?";
        PreparedStatement psClass = con.prepareStatement(classQuery);
        psClass.setString(1, facId);
        ResultSet rsClass = psClass.executeQuery();

        while (rsClass.next()) {
            classes.add(rsClass.getString("Class_ID"));
        }
        rsClass.close();
        psClass.close();

        con.close();
    }
    catch(Exception e){
    	e.printStackTrace();
    }
	%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h2>Welcome, <%= fac.getName() %></h2>
	<h3>Select course, class and date to mark attendance: </h3>
	
	<form action="Attendance.jsp" method="post">
        <label for=course>Select Course:</label>
        <select name="selectedCourse" id="course" required>
        	<option value="">Select Course</option>
        	<%for(String course: courses){ %>
        		<option value="<%=course %>"><%= course %></option>
        	<%} %>
        	</select>
        	<br><br>
        	
        	<!-- Class Selection -->
        	<label for="classId">Select Class:</label>
        <select name="selectedClass" id="classId" required>
            <option value="">Select Class</option>
            <% for (String classId : classes) { %>
                <option value="<%= classId %>"><%= classId %></option>
            <% } %>
        </select>
        <br><br>

        <!-- Date Selection -->
        <label for="attendanceDate">Select Date:</label>
        <input type="date" name="attendanceDate" id="attendanceDate" required>
        <br><br>

        <button type="submit">Proceed to Attendance</button>
    </form>
    
    <br><br>
    
    <h3>Select parameters to see attendance: </h3>
    <form action="ViewAttendance.jsp" method="get">
    	<label for="course">Select course: </label>
    	<select name="selectedCourse" id="course" required>
    		<option value="">Select Course</option>
    		<%for(String course : courses){ %>
    			<option value="<%=course %>"><%= course %></option>
    		<%} %>	
    	</select>
    	<br><br>
    	
    	<label for="classId">Select Class:</label>
    	<select name="selectedClass" id="classId" required>
    		<option value="">Select Class</option>
    		<%for(String classId : classes){ %>
    			<option value="<%= classId %>"><%= classId %></option>
    		<%} %>
    	</select>
    	<br><br>
    	
    	<label for="attendanceDate">Select Date:</label>
    	<input type="date" name="attendanceDate" id="attendanceDate" required>
    	<br><br>
    	
    	<button type="submit">Show Attendance</button>
    	
    </form>
    <br><br>
    <form action="FacultyLogoutServlet" method="get">
    	<button type="submit" >Log out</button>
    </form>
    
</body>
</html>