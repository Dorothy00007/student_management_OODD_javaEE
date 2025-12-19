import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import utils.DBConnection;
public class studentDAO {
		public static Student getUserByEmail(String email) {
	        Student user = null;
	        try (Connection conn = DBConnection.getConnection()) {
	            String sql = "SELECT * FROM student WHERE email = ?";
	            PreparedStatement stmt = conn.prepareStatement(sql);
	            stmt.setString(1, email);
	            ResultSet rs = stmt.executeQuery();

	            if (rs.next()) {
	                user = new Student();
	                user.setEmail(rs.getString("email"));
	                // Add more fields as needed
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return user;
	    }
	}


