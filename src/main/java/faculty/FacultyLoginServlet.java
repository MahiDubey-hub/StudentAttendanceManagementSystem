package faculty;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Dao.DaoClass;
import Model.Faculty;

/**
 * Servlet implementation class FacultyLoginServlet
 */
@WebServlet("/facLogin")
public class FacultyLoginServlet extends HttpServlet {
	
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		String pass = request.getParameter("password");
		
		DaoClass dao = new DaoClass();
		Faculty fac = new Faculty();
		if(dao.checkIdPassword(id,pass)) {
			fac = dao.getFaculty(id);
			HttpSession session = request.getSession();
			session.setAttribute("facobj",fac);
			response.sendRedirect("FacultyPageAfterLogin.jsp");
		}
		else {
			response.sendRedirect("faculty.jsp");
		}
	}


}
