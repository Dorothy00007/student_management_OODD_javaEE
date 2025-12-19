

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
 * Servlet implementation class contactServlet
 */
@WebServlet("/contactServlet")
public class contactServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public contactServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Get data from form
        String tname = request.getParameter("name");
        String email = request.getParameter("email");
        String message = request.getParameter("message");

        Connection conn = null;
        PreparedStatement pst = null;

        try {
            // 1. Load MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // 2. Connect to database (use your DB name, username, password)
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagement", "root", "");

            // 3. Write SQL Insert Query
            String sql = "INSERT INTO report (name, email, message) VALUES (?, ?, ?)";
            pst = conn.prepareStatement(sql);

            // 4. Set parameters
            pst.setString(1, tname);
            pst.setString(2, email);
            pst.setString(3, message);

            // 5. Execute update
            int rows = pst.executeUpdate();

            if (rows > 0) {
            	response.sendRedirect("home.html");
            } else {
                out.println("<h2>Failed !</h2>");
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