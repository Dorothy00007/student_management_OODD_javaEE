<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*,java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Dashboard</title>
  
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <!-- Icons -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

  <style>
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f4f6f9;
    }
    .sidebar {
      height: 100vh;
      width: 220px;
      position: fixed;
      top: 0;
      left: 0;
      background-color: #343a40;
      padding-top: 20px;
    }
    .sidebar a {
      color: white;
      display: block;
      padding: 12px;
      text-decoration: none;
      font-size: 16px;
      transition: 0.3s;
    }
    .sidebar a:hover {
      background-color: #495057;
      border-radius: 5px;
    }
    .content {
      margin-left: 220px;
      padding: 20px;
    }
    .card {
      border-radius: 15px;
    }
    .navbar {
      border-radius: 0 0 15px 15px;
    }
  </style>
</head>
<body>

  <!-- Sidebar -->
  <div class="sidebar">
    <h4 class="text-center text-white mb-4"><i class="fas fa-user-shield"></i> Admin</h4>
    <a href="adminDashboard.jsp"><i class="fas fa-tachometer-alt me-2"></i> Dashboard</a>
    <a href="j2se.jsp"><i class="fas fa-tachometer-alt me-2"></i> JavaSE class Students</a>
    <a href="j2ee.jsp"><i class="fas fa-tachometer-alt me-2"></i> JavaEE class Students</a>
    <a href="home.html"><i class="fas fa-cogs me-2"></i> Home</a>
    <a href="teacherDashboard.jsp"><i class="fas fa-users me-2"></i> Teachers</a>
    <a href="courseDashboard.jsp"><i class="fas fa-book me-2"></i> Courses</a>
    <a href="addTeacher.html"><i class="fas fa-user-tie me-2"></i>Add Teachers</a>
   	
    <a href="logout.jsp"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
  </div>

  <!-- Content -->
  <div class="content">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
      <div class="container-fluid">
        <a class="navbar-brand" href="#">Student Management Admin</a>
      </div>
    </nav>

    <!-- Dashboard Cards -->
    <div class="row g-3 mb-4">
      <div class="col-md-3">
        <div class="card text-white bg-primary shadow p-3">
          <div class="card-body">
            <h5 class="card-title"><i class="fas fa-users"></i> Total Students</h5>
            <h3>
              <%-- Example: Fetch student count dynamically --%>
              <%
                int studentCount = 0;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagement", "root", "");
                    Statement st = conn.createStatement();
                    ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM student");
                    if(rs.next()){
                        studentCount = rs.getInt(1);
                    }
                    conn.close();
                } catch(Exception e){
                    e.printStackTrace();
                }
                out.print(studentCount);
              %>
            </h3>
          </div>
        </div>
      </div>
      <div class="col-md-3">
        <div class="card text-white bg-success shadow p-3">
          <div class="card-body">
            <h5 class="card-title"><i class="fas fa-book"></i> Courses</h5>
            <h3>
            	<%-- Example: Fetch course count dynamically --%>
              <%
                int cCount = 0;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagement", "root", "");
                    Statement st = conn.createStatement();
                    ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM course");
                    if(rs.next()){
                        cCount = rs.getInt(1);
                    }
                    conn.close();
                } catch(Exception e){
                    e.printStackTrace();
                }
                out.print(cCount);
              %>
            </h3>
          </div>
        </div>
      </div>
      <div class="col-md-3">
        <div class="card text-white bg-warning shadow p-3">
          <div class="card-body">
            <h5 class="card-title"><i class="fas fa-user-tie"></i> Teachers</h5>
            <h3>
            	<%-- Example: Fetch course count dynamically --%>
              <%
                int tCount = 0;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagement", "root", "");
                    Statement st = conn.createStatement();
                    ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM teacher");
                    if(rs.next()){
                        tCount = rs.getInt(1);
                    }
                    conn.close();
                } catch(Exception e){
                    e.printStackTrace();
                }
                out.print(tCount);
              %>
            </h3>
          </div>
        </div>
      </div>
     <!-- <div class="col-md-3">
        <div class="card text-white bg-danger shadow p-3">
          <div class="card-body">
            <h5 class="card-title"><i class="fas fa-bell"></i> Alerts</h5>
            <h3>5</h3>
          </div>
        </div>
      </div> -->
    </div>

    <!-- Table Section -->
    <div class="card shadow">
      <div class="card-header bg-dark text-white">
        <h5 class="mb-0"><i class="fas fa-users"></i> Student Records</h5>
      </div>
      <div class="card-body">
        <table class="table table-striped table-hover">
          <thead class="table-dark">
            <tr>
              <th>ID</th>
              <th>Name</th>
              <th>Email</th>
              <th>Course</th>
              <th>Phone</th>
              <th>Address</th>
              <th>Password</th>
              <th>CPassword</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
            <%
              try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagement", "root", "");
                Statement st = conn.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM student WHERE course='JavaSE'");
                while(rs.next()){
            %>
            <tr>
              <td><%= rs.getInt("sid") %></td>
              <td><%= rs.getString("sname") %></td>
              <td><%= rs.getString("email") %></td>
              <td><%= rs.getString("course") %></td>
              <td><%= rs.getString("phone") %></td>
              <td><%= rs.getString("address") %></td>
              <td><%= rs.getString("pw") %></td>
              <td><%= rs.getString("cpw") %></td>
              <td>
                <button class="btn btn-sm btn-info"><a href="updateStudent.jsp"><i class="fas fa-edit"></i></a>
                </button>
                <button class="btn btn-sm btn-danger"><a href="deleteStudent.jsp"><i class="fas fa-trash"></i></a></button>
              </td>
            </tr>
            <%
                }
                conn.close();
              } catch(Exception e){
                out.println("<tr><td colspan='5'>Error: "+e.getMessage()+"</td></tr>");
              }
            %>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

  <!-- Example JavaScript -->
  <script>
    // Example: Show an alert when clicking delete button
  //  document.querySelectorAll('.btn-danger').forEach(btn => {
  //    btn.addEventListener('click', () => {
  //      alert("Delete function will be implemented here!");
  //    });
  //  });
  </script>
</body>
</html>
