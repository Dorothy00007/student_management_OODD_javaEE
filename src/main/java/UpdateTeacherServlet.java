

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class UpdateTeacherServlet
 */
@WebServlet("/UpdateTeacherServlet")
public class UpdateTeacherServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateTeacherServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String sidStr = request.getParameter("tid");
        String tname = request.getParameter("tname");
        String email = request.getParameter("email");
        String course = request.getParameter("specialize");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String salary = request.getParameter("salary");
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/studentmanagement", "root", "");

            PreparedStatement ps = conn.prepareStatement(
                "UPDATE teacher SET tname=?, email=?, specialize=?, phone=?, address=?, salary=? WHERE tid=?");
            ps.setString(1, tname);
            ps.setString(2, email);
            ps.setString(3, course);
            ps.setString(4, phone);
            ps.setString(5, address);
            ps.setString(6, salary);
            ps.setInt(7, Integer.parseInt(sidStr));

            ps.executeUpdate();
            conn.close();

            // ✅ Redirect back to list.jsp
            response.sendRedirect("updateTeacher.jsp");

        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
