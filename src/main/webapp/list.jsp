<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Student List</title>
</head>
<body>
<h2>Student List</h2>
<table border="1" cellpadding="10" style="border-collapse:collapse;">
  <tr>
    <th>ID</th><th>Name</th><th>Email</th><th>Action</th>
  </tr>

<%
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagement","root","");
    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM student");
    while(rs.next()) {
%>
    <tr>
      <td><%= rs.getInt("sid") %></td>
      <td><%= rs.getString("sname") %></td>
      <td><%= rs.getString("email") %></td>
      <td>
        <a href="edit.jsp?sid=<%= rs.getInt("sid") %>">Edit</a>
      </td>
    </tr>
<%
    }
    conn.close();
%>
</table>
</body>
</html>