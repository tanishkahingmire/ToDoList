<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Todo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="Style.css">
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-custom ">
        <div class="container-fluid">
            <a class="navbar-brand text-white fw-bold" href="todos">Todo App</a>
            <a class="navbar-brand text-white fw-bold" href="display.jsp">Todos</a>
            <a class="navbar-brand text-white fw-bold" href="Addtodo.jsp">Add ToDos</a>
            <a class="navbar-brand text-white fw-bold" href="edit_to.jsp">Edit ToDos</a>
            <div class="d-flex">
                <a href="index.jsp" class="btn btn-outline-light">Logout</a>
            </div>
        </div>
    </nav>

    <!-- Add Todo Form -->
    <div class="container d-flex justify-content-center align-items-center vh-50">
        <div class="container-box">
            <h2 class="mb-4">Add Todo</h2>
            <form action="AddTodoServlet" method="post">
              
                
                <div class="mb-3">
                    <label class="form-label">Todo Title</label>
                    <input type="text" id="title" name="title" class="form-control" required>
                </div>

               
                <div class="mb-3">
                    <label class="form-label">Todo Description</label>
                    <input type="text" id="description" name="description" class="form-control" required>
                </div>

                
                <div class="mb-3">
                    <label class="form-label">Todo Status</label>
                    <select name="status" class="form-select" id="status"name="status">
                        <option value="Pending">Pending</option>
                        <option value="In Progress">In Progress</option>
                        <option value="Completed">Completed</option>
                    </select>
                </div>

               
                <div class="mb-3">
                    <label class="form-label">Todo Target Date</label>
                    <input type="date" id="targetDate" name="targetDate" class="form-control" required>
                </div>

                <!-- Submit -->
                <button type="submit" class="btn btn-success">Save</button>
            </form>
        </div>
    </div>

  

</body>
</html>