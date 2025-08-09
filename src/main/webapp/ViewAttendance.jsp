<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<html>
<head>
    <title>View Attendance</title>
</head>
<body>
    <h2>Attendance Records</h2>
    <table border="1">
        <tr>
            <th>Student ID</th>
            <th>Name</th>
            <th>Status</th>
        </tr>
        <%
            String selectedClass = request.getParameter("selectedClass");
            String selectedCourse = request.getParameter("selectedCourse");
            String attendanceDate = request.getParameter("attendanceDate");

            String url = "jdbc:mysql://localhost:3306/iet";
            String username = "root"; 
            String password = "0202";
            
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(url, username, password);
                String query = "SELECT distinct a.Student_ID, s.Name, Status FROM Attendance a,Student s WHERE a.Class_ID=? AND Course_Code=? AND Date=? and s.class_id=a.class_id and a.student_id=s.Enrollment_number";
                PreparedStatement ps = con.prepareStatement(query);
                ps.setString(1, selectedClass);
                ps.setString(2, selectedCourse);
                ps.setString(3, attendanceDate);
                ResultSet rs = ps.executeQuery();
                
                while (rs.next()) {
        %>
                    <tr>
                        <td><%= rs.getString("Student_ID") %></td>
                        <td><%= rs.getString("Name") %></td>
                        <td><%= rs.getString("Status") %></td>
                    </tr>
        <%
                }
                rs.close();
                ps.close();
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
    </table>
</body>
</html>
