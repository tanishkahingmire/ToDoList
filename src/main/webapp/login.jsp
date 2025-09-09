<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
 <meta charset="UTF-8">
 <title>Login - ToDo App</title>
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
 <link rel="stylesheet" href="Style.css">
</head>
<body>

  <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-3">
  <div class="container-fluid">
    <!-- Brand / Logo -->
    <a class="navbar-brand" href="index.jsp">ToDo App</a>

   
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>

    
    <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
      <ul class="navbar-nav">
        <li class="nav-item me-2">
          <a href="login.jsp" class="btn btn-light">Sign In</a>
        </li>
        <li class="nav-item">
          <a href="Registration.jsp" class="btn btn-light">Sign Up</a>
        </li>
      </ul>
    </div>
  </div>
</nav>
  
  <!-- Login Card -->
 <div class="d-flex justify-content-center align-items-center vh-50">
  <div class="card login-card shadow p-4 mt-5">
    <h3 class="text-center mb-4">Login</h3>
    <form action="LoginServlet" method="POST">
      
      <div class="mb-3">
        <label for="username" class="form-label">Username</label>
        <input type="text" class="form-control" id="username"name="username"placeholder="Enter username">
      </div>

      
      <div class="mb-3">
        <label for="password" class="form-label">Password</label>
        <input type="password" class="form-control" id="password" name="password"placeholder="Enter password">
      </div>

      
      <div class="d-grid">
        <button type="submit" class="btn btn-login">Login</button>
      </div>
    </form>
  </div>
</div>  

  <!-- Bottom Orange Footer -->
  <div class="footer-bar bg-dark"></div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
