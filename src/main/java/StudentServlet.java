

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import utils.DBConnection;

/**
 * Servlet implementation class StudentServlet
 */
@WebServlet("/StudentServlet")
public class StudentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public StudentServlet() {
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
	 protected void doPost(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {
	        
		 response.setContentType("text/html");
	        PrintWriter out = response.getWriter();

	        // Get data from form
	        String sname = request.getParameter("sname");
	        String email = request.getParameter("email");
	        String course = request.getParameter("course");
	        String phone = request.getParameter("phone");
	        String address = request.getParameter("address");
	        String pw = request.getParameter("pw");
	        String cpw = request.getParameter("cpw");

	        Connection conn = null;
	        PreparedStatement pst = null;

	        try {
	            // 1. Load MySQL Driver
	            Class.forName("com.mysql.cj.jdbc.Driver");

	            // 2. Connect to database (use your DB name, username, password)
	            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagement", "root", "");

	            // 3. Write SQL Insert Query
	            String sql = "INSERT INTO student (sname, email, course, phone, address, pw, cpw) VALUES (?, ?, ?, ?, ?, ?, ?)";
	            pst = conn.prepareStatement(sql);

	            // 4. Set parameters
	            pst.setString(1, sname);
	            pst.setString(2, email);
	            pst.setString(3, course);
	            pst.setString(4, phone);
	            pst.setString(5, address);
	            pst.setString(6, pw);
	            pst.setString(7, cpw);

	            // 5. Execute update
	            int rows = pst.executeUpdate();

	            if (rows > 0) {
	            	response.sendRedirect("home.html");
//	                out.println("<h2>Registration successful!</h2>");
	            } else {
	                out.println("<h2>Failed to register!</h2>");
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
	 
//	        
//	        // show back data
//	        out.println("<h2>Data Received from Form</h2>");
//	        out.println("<p>Name: " + sname + "</p>");
//	        out.println("<p>Email: " + email + "</p>");
//	        out.println("<p>Course: " + course + "</p>");
//	        out.println("<p>Phone: " + phone + "</p>");
//	        out.println("<p>Address: " + address + "</p>");
//	        out.println("<p>Password: " + pw + "</p>");
//	        out.println("<p>Comfirm Password: " + cpw + "</p>");
	        
	        
	}

