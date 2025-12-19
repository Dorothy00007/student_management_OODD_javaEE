<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Update</title>
</head>
<body>
<%@ page import="java.sql.*" %>
<%
    int sid = Integer.parseInt(request.getParameter("sid"));
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagement","root","");
    PreparedStatement ps = conn.prepareStatement("SELECT * FROM student WHERE sid=?");
    ps.setInt(1, sid);
    ResultSet rs = ps.executeQuery();
    rs.next();
%>

<form action="UpdateServlet" method="post">
  <input type="hidden" name="sid" value="<%= rs.getInt("sid") %>">
  Name: <input type="text" name="sname" value="<%= rs.getString("sname") %>"><br>
  Email: <input type="text" name="email" value="<%= rs.getString("email") %>"><br>
  Course: <input type="text" name="course" value="<%= rs.getString("course") %>"><br>
  Phone: <input type="text" name="phone" value="<%= rs.getString("phone") %>"><br>
  Address: <input type="text" name="address" value="<%= rs.getString("address") %>"><br>
  Password: <input type="text" name="pw" value="<%= rs.getString("pw") %>"><br>
  ConfirmPassword: <input type="text" name="cpw" value="<%= rs.getString("cpw") %>"><br>
  
  <button type="submit">Update</button>
</form>

<%
    conn.close();
%>

</body>
</html>