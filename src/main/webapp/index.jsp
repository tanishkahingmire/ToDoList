<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ToDo App - Home</title>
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


  <!-- Page Content -->
  <div class="container my-5">
    <div class="img-container">
      <img src="ToDO.jpg" alt="ToDo App Logo">
      <h1>Welcome to ToDo App</h1>
      <p class="caption">Organize your tasks efficiently and boost productivity 🚀</p>
    </div>
  </div>

<!-- Bottom Orange Footer -->
  <div class="footer-bar bg-dark"></div>
  
</body>
</html>
