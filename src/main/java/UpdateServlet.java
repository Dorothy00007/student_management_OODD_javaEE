import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/UpdateServlet")   // 👈 this is the URL pattern
public class UpdateServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        String sidStr = request.getParameter("sid");
        String sname = request.getParameter("sname");
        String email = request.getParameter("email");
        String course = request.getParameter("course");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String pw = request.getParameter("pw");
        String cpw = request.getParameter("cpw");
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/studentmanagement", "root", "");

            PreparedStatement ps = conn.prepareStatement(
                "UPDATE student SET sname=?, email=?, course=?, phone=?, address=?, pw=? , cpw=? WHERE sid=?");
            ps.setString(1, sname);
            ps.setString(2, email);
            ps.setString(3, course);
            ps.setString(4, phone);
            ps.setString(5, address);
            ps.setString(6, pw);
            ps.setString(7, cpw);
            ps.setInt(8, Integer.parseInt(sidStr));

            ps.executeUpdate();
            conn.close();

            // ✅ Redirect back to list.jsp
            response.sendRedirect("update.jsp");

        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
