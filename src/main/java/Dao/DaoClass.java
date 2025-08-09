package Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import Model.Attendance;
import Model.ClassInfo;
import Model.Course;
import Model.Faculty;
import Model.Student;

public class DaoClass {
	
	String url = "jdbc:mysql://localhost:3306/iet";
    String username = "root";
    String password = "0202";
    
    public boolean checkIdPassword(String id, String pass) {
    	
    	try {
    		Class.forName("com.mysql.cj.jdbc.Driver");
    		Connection con = DriverManager.getConnection(url,username,password);
    		String query = "select password from faculty where id = ?";
    		PreparedStatement ps = con.prepareStatement(query);
    		ps.setString(1, id);
    		ResultSet rs = ps.executeQuery();
    		if(!rs.next()) {
    			System.out.println("Id does not exist");
    			return false;
    		}
    		
    		String temp = rs.getString("password");
    		if(temp.equals(pass)) {
				rs.close();
				ps.close();
				con.close();
				return true;
			}	
    	}
    	catch(Exception e) {
    		System.out.println(e.getMessage());
    	}
    	return false;
    }
    
    public Faculty getFaculty(String id) {
    	Faculty facobj = new Faculty();
    	try {
    		Class.forName("com.mysql.cj.jdbc.Driver");
    		Connection con = DriverManager.getConnection(url,username,password);
    		String query = "select * from faculty where id = ?";
    		PreparedStatement ps = con.prepareStatement(query);
    		ps.setString(1, id);
    		ResultSet rs = ps.executeQuery();
    		rs.next();
    		facobj.setId(id);
    		facobj.setEmail(rs.getString("Email"));
    		facobj.setName(rs.getString("Name"));
    		facobj.setPassword(rs.getString("password"));
    		rs.close();
			ps.close();
			con.close();
			//return facobj;
    	}
    	catch(Exception e) {
    		System.out.println(e.getMessage());
    	}
    	return facobj;
    	
    }
    
    public Student getStudent(String eno) {
    	Student studobj = new Student();
    	try {
    		Class.forName("com.mysql.cj.jdbc.Driver");
    		Connection con = DriverManager.getConnection(url,username,password);
    		String query = "select * from student where Enrollment_number = ?";
    		PreparedStatement ps = con.prepareStatement(query);
    		ps.setString(1, eno);
    		ResultSet rs = ps.executeQuery();
    		rs.next();
    		studobj.setClass_id(rs.getString("class_ID"));
    		studobj.setClass_id(rs.getString("Enrollment_number"));
    		studobj.setName(rs.getString("Name"));
    		studobj.setSemester(rs.getInt("semester"));
    		rs.close();
			ps.close();
			con.close();
			//return facobj;
    	}
    	catch(Exception e) {
    		System.out.println(e.getMessage());
    	}
    	return studobj;
    }
    
    public ClassInfo getClass(String eno) {
    	ClassInfo classobj = new ClassInfo();
    	try {
    		Class.forName("com.mysql.cj.jdbc.Driver");
    		Connection con = DriverManager.getConnection(url,username,password);
    		String query = "select * from Class where id = ?";
    		PreparedStatement ps = con.prepareStatement(query);
    		ps.setString(1, eno);
    		ResultSet rs = ps.executeQuery();
    		rs.next();
    		classobj.setId(rs.getString("ID"));
    		classobj.setName(rs.getString("Name"));
    		classobj.setClassCoordinatorId(rs.getString("class_coordinator_id"));
    		rs.close();
			ps.close();
			con.close();
			//return facobj;
    	}
    	catch(Exception e) {
    		System.out.println(e.getMessage());
    	}
    	return classobj;
    }
    
    public Course getCourse(String eno) {
    	Course courseobj = new Course();
    	try {
    		Class.forName("com.mysql.cj.jdbc.Driver");
    		Connection con = DriverManager.getConnection(url,username,password);
    		String query = "select * from student Course course_code = ?";
    		PreparedStatement ps = con.prepareStatement(query);
    		ps.setString(1, eno);
    		ResultSet rs = ps.executeQuery();
    		rs.next();
    		courseobj.setCourseCode(rs.getString("Course_Code"));
    		courseobj.setName(rs.getString("Name"));
    		courseobj.setFacultyId(rs.getString("Faculty_Id"));
    		rs.close();
			ps.close();
			con.close();
			//return facobj;
    	}
    	catch(Exception e) {
    		System.out.println(e.getMessage());
    	}
    	return courseobj;
    }
    
//    public Attendance getAttendance(String eno) {
//    	Attendance attendobj = new Attendance();
//    	try {
//    		Class.forName("com.mysql.cj.jdbc.Driver");
//    		Connection con = DriverManager.getConnection(url,username,password);
//    		String query = "select * from student where Enrollment_number = ?";
//    		PreparedStatement ps = con.prepareStatement(query);
//    		ps.setString(1, eno);
//    		ResultSet rs = ps.executeQuery();
//    		rs.next();
//    		attendobj.setClassId("Class_Id");
//    		attendobj.setCourseCode("Couse_code");
//    		attendobj.setDate("Date");
//    		attendobj.setFacultyId("Faculty_Id");
//    		attendobj.setStatus("Status");
//    		att
//    		rs.close();
//			ps.close();
//			con.close();
//			//return facobj;
//    	}
//    	catch(Exception e) {
//    		System.out.println(e.getMessage());
//    	}
//    	return attendobj;
//    }
}
