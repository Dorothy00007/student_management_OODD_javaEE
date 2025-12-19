<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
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

  <title>Update Student</title>
  <!-- Bootstrap -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: linear-gradient(135deg, #74ebd5 0%, #9face6 100%);
      font-family: 'Segoe UI', sans-serif;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .update-card {
      background: #fff;
      border-radius: 15px;
      box-shadow: 0px 8px 20px rgba(0,0,0,0.2);
      padding: 30px;
      width: 500px;
      animation: fadeIn 1s ease-in-out;
    }
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-20px);}
      to { opacity: 1; transform: translateY(0);}
    }
    .form-control:focus {
      border-color: #6a11cb;
      box-shadow: 0 0 8px rgba(106, 17, 203, 0.3);
    }
    .btn-custom {
      background: linear-gradient(90deg, #6a11cb, #2575fc);
      border: none;
      color: white;
      font-weight: bold;
      transition: 0.3s;
    }
    .btn-custom:hover {
      opacity: 0.9;
      transform: scale(1.02);
    }
    h2 {
      text-align: center;
      margin-bottom: 20px;
      color: #333;
    }
  </style>
</head>
<body>
  <div class="update-card">
  <a class="nav-link active" href="adminDashboard.jsp">Dashboard</a>
    <h2>Update Student</h2>
    
    <form action="UpdateServlet" method="post">
      <input type="hidden" name="sid" value="<%= rs.getInt("sid") %>">

      <div class="mb-3">
        <label class="form-label">Name</label>
        <input type="text" name="sname" class="form-control" value="<%= rs.getString("sname") %>" required>
      </div>

      <div class="mb-3">
        <label class="form-label">Email</label>
        <input type="email" name="email" class="form-control" value="<%= rs.getString("email") %>" required>
      </div>

      <div class="mb-3">
        <label class="form-label">Course</label>
        <input type="text" name="course" class="form-control" value="<%= rs.getString("course") %>" required>
      </div>

      <div class="mb-3">
        <label class="form-label">Phone</label>
        <input type="text" name="phone" class="form-control" value="<%= rs.getString("phone") %>" required>
      </div>

      <div class="mb-3">
        <label class="form-label">Address</label>
        <input type="text" name="address" class="form-control" value="<%= rs.getString("address") %>" required>
      </div>

      <div class="mb-3">
        <label class="form-label">Password</label>
        <input type="text" name="pw" class="form-control" value="<%= rs.getString("pw") %>" required>
      </div>

      <div class="mb-3">
        <label class="form-label">Confirm Password</label>
        <input type="text" name="cpw" class="form-control" value="<%= rs.getString("cpw") %>" required>
      </div>

      <button type="submit" class="btn btn-custom w-100">Update</button>
    </form>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%
    conn.close();
%>
