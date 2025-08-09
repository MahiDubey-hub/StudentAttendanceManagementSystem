<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="Model.Student" %>

<%
    // Retrieve form data from FacultyPageAfterLogin.jsp
    String selectedCourse = request.getParameter("selectedCourse");
    String selectedClass = request.getParameter("selectedClass");
    String attendanceDate = request.getParameter("attendanceDate");

    // Check if faculty is logged in
    HttpSession sessionFaculty = request.getSession(false);
    if (sessionFaculty == null || sessionFaculty.getAttribute("facobj") == null) {
        response.sendRedirect("faculty.jsp"); // Redirect if session expired
        return;
    }

    List<Student> students = new ArrayList<>();
    String url = "jdbc:mysql://localhost:3306/iet";
    String username = "root";
    String password = "0202";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, username, password);

        // Fetch students from the selected class
        String query = "SELECT Enrollment_number, Name FROM student WHERE Class_ID = ?";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, selectedClass);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Student student = new Student();
            student.setEnrollmentNo(rs.getString("Enrollment_number"));
            student.setName(rs.getString("Name"));
            students.add(student);
        }

        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mark Attendance</title>
</head>
<body>
    <h2>Mark Attendance for <%= selectedCourse %> - Class <%= selectedClass %> on <%= attendanceDate %></h2>

    <form action="SubmitAttendanceServlet" method="post">
        <input type="hidden" name="selectedCourse" value="<%= selectedCourse %>">
        <input type="hidden" name="selectedClass" value="<%= selectedClass %>">
        <input type="hidden" name="attendanceDate" value="<%= attendanceDate %>">

        <table border="1">
            <tr>
                <th>Enrollment Number</th>
                <th>Student Name</th>
                <th>Present</th>
            </tr>
            <% for (Student student : students) { %>
                <tr>
                    <td><%= student.getEnrollmentNo() %></td>
                    <td><%= student.getName() %></td>
                    <td>
                        <input type="checkbox" name="attendance" value="<%= student.getEnrollmentNo() %>">
                    </td>
                </tr>
            <% } %>
        </table>

        <br>
        <button type="submit">Submit Attendance</button>
    </form>

    <br>
    <a href="FacultyPageAfterLogin.jsp">Back to Dashboard</a>
</body>
</html>
