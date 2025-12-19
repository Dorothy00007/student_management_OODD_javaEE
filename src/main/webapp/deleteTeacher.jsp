<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
    <%@ page import="java.util.*" %>
<html>
<head>
    <title>Delete Students</title>
    <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <!-- Icons -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="card shadow">
      <div class="card-header bg-dark text-white">
        <h5 class="mb-0"><i class="fas fa-users"></i> <a href="adminDashboard.jsp" style="text-decoration:none;color:white">Student Records</a></h5>
      </div>
      <div class="card-body">
        <table class="table table-striped table-hover">
          <thead class="table-white">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
              <th>Specialize</th>
              <th>Phone</th>
              <th>Address</th>
              <th>Salary</th>
              <th>Action</th>
        </tr>
        <%
            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagement", "root", "");
                stmt = conn.createStatement();
                rs = stmt.executeQuery("SELECT * FROM teacher");

                while (rs.next()) {
                    int id = rs.getInt("tid");
                    String name = rs.getString("tname");
                    String email = rs.getString("email");
                    String course = rs.getString("specialize");
                    String phone = rs.getString("phone");
                    String address = rs.getString("address");
                    String salary = rs.getString("salary");
        %>
        <tr>
            <td><%= id %></td>
            <td><%= name %></td>
            <td><%= rs.getString("email") %></td>
              <td><%= rs.getString("specialize") %></td>
              <td><%= rs.getString("phone") %></td>
              <td><%= rs.getString("address") %></td>
              <td><%= rs.getString("salary") %></td>
            <td>
                <form action="DeleteTeacherServlet" method="post">
                    <input type="hidden" name="tid" value="<%= id %>" />
                    <input type="submit" value="Delete" />
                </form>
            </td>
        </tr>
        <%
                }
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            } finally {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            }
        %>
    </table>
    
    <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    
</body>
</html>