<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.*" %>
    
    <%
    String idParam = request.getParameter("id");
    int id = 0;
    String title = "";
    String description = "";
    String status = "";
    String targetDate = "";

    if (idParam != null) {
        id = Integer.parseInt(idParam);
        String connectionUrl="jdbc:mysql://localhost:3306/ToDoList";
        String userid="root";
        String password="";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection connection = DriverManager.getConnection(connectionUrl, userid, password);

            String sql = "SELECT * FROM addtodo WHERE id = ?";
            PreparedStatement stmt = connection.prepareStatement(sql);
            stmt.setInt(1, id);

            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                title = rs.getString("title");
                description = rs.getString("description");
                status = rs.getString("status");
                targetDate = rs.getString("targetDate");
            }

            rs.close();
            stmt.close();
            connection.close();
        } catch(Exception e){
            e.printStackTrace();
        }
    }
%>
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

    <!-- Edit Todo Form -->
    <div class="container d-flex justify-content-center align-items-center vh-50">
        <div class="container-box">
            <h2 class="mb-4">Edit Todo</h2>
            <form action="updateTodoServlet" method="post">
                <input type="hidden" name="id" value="<%= id %>">
                
    
                    
                <div class="mb-3">
                    <label class="form-label">Todo Title</label>
                    <input type="text" id="title" name="title" value="<%= title %>" class="form-control" required>
                </div>

                
                <div class="mb-3">
                    <label class="form-label">Todo Description</label>
                    <input type="text" id="description" name="description" value="<%= description %>" class="form-control" required>
                </div>

               
                <div class="mb-3">
                    <label class="form-label">Todo Status</label>
                    <select name="status" class="form-select" id="status"name="status">
                        <option value="Pending" <%=status.equals("Pending") ?"selected"  :"" %>>Pending</option>
                        <option value="In Progress" <%=status.equals("In Progress") ?"selected"  :"" %>>In Progress</option>
                        <option value="Completed" <%=status.equals("Completed") ?"selected"  :"" %>>Completed</option>
                    </select>
                </div>

               
                <div class="mb-3">
                    <label class="form-label">Todo Target Date</label>
                    <input type="date" id="targetDate" name="targetDate"  value="<%= targetDate %>"  class="form-control" required>
                </div>

                <!-- Submit -->
                <button type="submit" class="btn btn-success">Update</button>
            </form>
        </div>
    </div>

  

</body>
</html>
