import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;


import utils.DBConnection;

public class UserDAO {
	public static User getUserByEmail(String email) {
        User user = null;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM users WHERE email = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                user = new User();
                user.setEmail(rs.getString("email"));
                // Add more fields as needed
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }
}


