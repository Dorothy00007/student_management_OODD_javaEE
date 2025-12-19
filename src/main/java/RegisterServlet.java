import java.io.*;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Get data from form
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String gender = request.getParameter("gender");
        String course = request.getParameter("course");

        Connection conn = null;
        PreparedStatement pst = null;

        try {
            // 1. Load MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // 2. Connect to database (use your DB name, username, password)
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagement", "root", "");

            // 3. Write SQL Insert Query
            String sql = "INSERT INTO students (name, email, gender, course) VALUES (?, ?, ?, ?)";
            pst = conn.prepareStatement(sql);

            // 4. Set parameters
            pst.setString(1, name);
            pst.setString(2, email);
            pst.setString(3, gender);
            pst.setString(4, course);

            // 5. Execute update
            int rows = pst.executeUpdate();

            if (rows > 0) {
                out.println("<h2>Registration successful!</h2>");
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
}
