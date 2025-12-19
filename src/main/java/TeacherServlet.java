

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class TeacherServlet
 */
@WebServlet("/TeacherServlet")
public class TeacherServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public TeacherServlet() {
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
		// TODO Auto-generated method stub
        
	 response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Get data from form
        String tname = request.getParameter("tname");
        String email = request.getParameter("email");
        String specialize = request.getParameter("specialize");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String salary = request.getParameter("salary");

        Connection conn = null;
        PreparedStatement pst = null;

        try {
            // 1. Load MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // 2. Connect to database (use your DB name, username, password)
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagement", "root", "");

            // 3. Write SQL Insert Query
            String sql = "INSERT INTO teacher (tname, email, specialize, phone, address, salary) VALUES (?, ?, ?, ?, ?, ?)";
            pst = conn.prepareStatement(sql);

            // 4. Set parameters
            pst.setString(1, tname);
            pst.setString(2, email);
            pst.setString(3, specialize);
            pst.setString(4, phone);
            pst.setString(5, address);
            pst.setString(6, salary);

            // 5. Execute update
            int rows = pst.executeUpdate();

            if (rows > 0) {
//                out.println("<h2>successfully inserted!</h2>");
            	response.sendRedirect("adminDashboard.jsp");
            } else {
                out.println("<h2>Failed to add!</h2>");
            }

        } catch (Exception e) {
            e.printStackTrace(out);
        } finally {
            try {
                if (pst != null) pst.close();
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace(out);
            }
        }
    }
        
}