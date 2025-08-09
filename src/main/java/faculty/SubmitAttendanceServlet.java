package faculty;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.Faculty;

import java.util.Arrays;

@WebServlet("/SubmitAttendanceServlet")
public class SubmitAttendanceServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // Database Connection Info
        String url = "jdbc:mysql://localhost:3306/iet";
        String username = "root"; 
        String password = "0202";

        // Retrieve form data
        String selectedCourse = request.getParameter("selectedCourse");
        String selectedClass = request.getParameter("selectedClass");
        String attendanceDate = request.getParameter("attendanceDate");
        String[] presentStudents = request.getParameterValues("attendance"); // Contains only present students

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("facobj") == null) {
            response.sendRedirect("login.jsp"); // Redirect to login if session expired
            return;
        }

        Faculty faculty = (Faculty) session.getAttribute("facobj"); 
        String facultyId = faculty.getId(); // Get faculty ID from session

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, username, password);

            // Fetch all students in the selected class
            String fetchStudentsQuery = "SELECT Enrollment_number FROM student WHERE Class_ID = ?";
            PreparedStatement psFetch = con.prepareStatement(fetchStudentsQuery);
            psFetch.setString(1, selectedClass);
            var rs = psFetch.executeQuery();

            while (rs.next()) {
                String studentId = rs.getString("Enrollment_number");
                String status = (presentStudents != null && Arrays.asList(presentStudents).contains(studentId)) 
                                ? "Present" 
                                : "Absent";

                // Insert attendance record
                String insertQuery = "INSERT INTO attendance (Student_ID, Class_ID, Course_Code, Faculty_ID, Date, Status) VALUES (?, ?, ?, ?, ?, ?)";
                PreparedStatement psInsert = con.prepareStatement(insertQuery);
                psInsert.setString(1, studentId);
                psInsert.setString(2, selectedClass);
                psInsert.setString(3, selectedCourse);
                psInsert.setString(4, facultyId);
                psInsert.setString(5, attendanceDate);
                psInsert.setString(6, status);
                psInsert.executeUpdate();
                psInsert.close();
            }

            rs.close();
            psFetch.close();
            con.close();

            response.sendRedirect("FacultyPageAfterLogin.jsp?message=Attendance Submitted Successfully");

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            response.sendRedirect("attendance.jsp?error=Error Occurred");
        }
    }
}
