

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class RetrieveCourse
 */
@WebServlet("/RetrieveCourse")
public class RetrieveCourse extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RetrieveCourse() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // HTML table header
        out.println("<html><head><title>Courses</title> <!-- Bootstrap CSS -->\r\n"
        		+ "  <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css\" rel=\"stylesheet\">");
        // 👇 CSS written inside <style>
        out.println("<style>");
//        out.println("table { border-collapse: collapse; width: 100%; margin:20px auto; }");
        out.println("table { border-collapse: collapse; width: 100%; margin:20px auto; }.navbar {\r\n"
        		+ "      background: #004080;\r\n"
        		+ "    }\r\n"
        		+ "    .navbar-brand, .nav-link {\r\n"
        		+ "      color: white !important;\r\n"
        		+ "      font-weight: 600;\r\n"
        		+ "    }");
        out.println("th, td { border: 1px solid black; padding: 12px; text-align: center; }");
        out.println("th { background-color:#657ecf; color: white; }");
        out.println("tr:nth-child(even) { background-color: #f2f2f2; }");
        out.println("</style>");
        out.println("</head><body> <!-- Navigation Bar -->\r\n"
        		+ "  <nav class=\"navbar navbar-expand-lg\">"
        		+ "    <div class=\"container\">\r\n"
        		+ "      <a class=\"navbar-brand\" href=\"#\">StudentMS</a>\r\n"
        		+ "      <button class=\"navbar-toggler\" type=\"button\" data-bs-toggle=\"collapse\" data-bs-target=\"#navbarNav\">\r\n"
        		+ "        <span class=\"navbar-toggler-icon\"></span>\r\n"
        		+ "      </button>\r\n"
        		+ "      \r\n"
        		+ "      <div class=\"collapse navbar-collapse\" id=\"navbarNav\">\r\n"
        		+ "        <ul class=\"navbar-nav ms-auto\">\r\n"
        		+ "          <li class=\"nav-item\"><a class=\"nav-link active\" href=\"home.html\">Home</a></li>\r\n"
        		+ "          <li class=\"nav-item\"><a class=\"nav-link\" href=\"RetrieveCourse\">Courses</a></li>\r\n"
        		+ "          <li class=\"nav-item\"><a class=\"nav-link\" href=\"loginform.html\">Login</a></li><li class=\"nav-item\"><a class=\"nav-link\" href=\"about.html\">About</a></li>\r\n"
        		
        		+ "          <li class=\"nav-item\"><a class=\"nav-link\" href=\"contact.html\" onclick=\"showAlert()\">Contact</a></li>\r\n"
        		+ "        </ul>\r\n"
        		+ "      </div>\r\n"
        		+ "    </div>\r\n"
        		+ "  </nav>\r\n"
        		+ "");

        out.println("<h2 style='text-align:center;'>Courses</h2>");
        out.println("<table>");
        out.println("<tr><th>ID</th><th>Name</th><th>Teacher</th><th>Fees</th><th>Duration(weeks)</th><th>Starting Date</th></tr>");
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagement", "root", "");

            String sql = "SELECT * FROM course";
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                out.println("<tr>");
                out.println("<td>" + rs.getInt("cid") + "</td>");
                out.println("<td>" + rs.getString("cname") + "</td>");
                out.println("<td>" + rs.getString("teacher") + "</td>");
                out.println("<td>" + rs.getString("cost") + "</td>");
                out.println("<td>" + rs.getString("duration") + "</td>");
                out.println("<td>" + rs.getString("startDate") + "</td>");
                out.println("</tr>");
            }

            out.println("</table>");
            out.println("</body></html>");

            conn.close();
        } catch (Exception e) {
            out.println("<p>Error: " + e.getMessage() + "</p>");
            e.printStackTrace();
        }
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
