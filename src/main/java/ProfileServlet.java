

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class ProfileServlet
 */
@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ProfileServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 // Example: Fetch user from session
		response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("sid") == null) {
            response.sendRedirect("login.html");
            return;
        }

        int sid = (int) session.getAttribute("sid");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/studentmanagement", "root", "");

            PreparedStatement ps = conn.prepareStatement("SELECT * FROM student WHERE sid=?");
            ps.setInt(1, sid);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                String sname = rs.getString("sname");
                String email = rs.getString("email");
                String course = rs.getString("course");
                String phone = rs.getString("phone");
                String address = rs.getString("address");

                out.println("<!DOCTYPE html>");
                out.println("<html lang='en'><head>");
                out.println("<meta charset='UTF-8'>");
                out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
                out.println("<title>Student Profile</title>");
                out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css' rel='stylesheet'>");
                out.println("<style>");
                out.println("body {background:#f8f9fa;font-family:'Segoe UI',sans-serif;}");
                out.println(".profile-card {max-width:700px;margin:50px auto;background:#fff;border-radius:15px;box-shadow:0 6px 12px rgba(0,0,0,0.1);overflow:hidden;}");
                out.println(".profile-header {background: url(\"https://img.freepik.com/free-photo/abstract-digital-grid-background_53876-97647.jpg\") no-repeat center center/cover;color:white;padding:30px 20px;text-align:center;}");
                out.println(".profile-header img {width:120px;height:120px;border-radius:50%;border:4px solid white;margin-bottom:15px;object-fit:cover;}");
                out.println(".profile-info {padding:25px;}");
                out.println(".profile-info h4 {font-weight:600;margin-bottom:20px;color:#343a40;}");
                out.println(".profile-info p {font-size:16px;margin:6px 0;}");
                out.println(".profile-info strong {color:#495057;}");
                out.println("</style></head><body>");

                out.println("<div class='container'><div class='profile-card'>");
                out.println("<div class='profile-header'>");
                out.println("<h2>" + sname + "</h2>");
                out.println("<p>" + course + "</p>");
                out.println("</div>");
                out.println("<div class='profile-info'>");
                out.println("<h4>Personal Information</h4>");
                out.println("<p><strong>Student ID:</strong> " + sid + "</p>");
                out.println("<p><strong>Name:</strong> " + sname + "</p>");
                out.println("<p><strong>Email:</strong> " + email + "</p>");
                out.println("<p><strong>Phone:</strong> " + phone + "</p>");
                out.println("<p><strong>Address:</strong> " + address + "</p>");
                out.println("<div style=\"text-align: right;\">\r\n"
                		+ "  <a href=\"home.html\" style=\"text-decoration: none; color: black;\">Go to home page</a>\r\n"
                		+ "</div>\r\n"
                		+ "");

                out.println("</div></div></div>");
                out.println("</body></html>");
            }
            conn.close();
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    }
}