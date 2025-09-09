
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.DriverManager" %>
<%@page import="java.sql.*" %>
<%
String connectionUrl="jdbc:mysql://localhost:3306/";
String database="ToDoList";
String userid="root";
String password="";
try{
	Class.forName("com.mysql.cj.jdbc.Driver");
}catch(ClassNotFoundException e){
	e.printStackTrace();
}
Connection con = null;
Statement stmt = null;
ResultSet rs = null;
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TODO List</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="Style.css">
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-custom ">
        <div class="container-fluid">
            <a class="navbar-brand text-white fw-bold">Todo App</a>
            <a class="navbar-brand text-white fw-bold" href="display.jsp">Todos</a>
            <a class="navbar-brand text-white fw-bold" href="Addtodo.jsp">Add ToDos</a>
            <a class="navbar-brand text-white fw-bold" href="edit_to.jsp">Edit ToDos</a>
            <div class="d-flex">
                <a href="index.jsp" class="btn btn-outline-light">Logout</a>
            </div>
        </div>
    </nav>

    <!-- Heading -->
    <h1 class="text-center text-success my-4">TODO LIST</h1>

    <!-- Table -->
    <div class="container">
        <table class="table table-bordered table-hover">
            <thead class="bg-success text-white">
                <tr>
                  <!--   <th scope="col">ID</th> -->
                     <th scope="col">Id</th> 
                    <th scope="col">Title</th>
                    <th scope="col">Todo Discription</th>
                    <th scope="col">Status</th>
                    <th scope="col">Target Date</th>
                    <th scope="col">Action</th>
                </tr>
            </thead>
            <%
                    try {
                       
                        con = DriverManager.getConnection(connectionUrl+database,userid,password);
                        stmt = con.createStatement();
                        String sql="SELECT * FROM addtodo";
                        rs=stmt.executeQuery(sql);
                        while (rs.next()) {
                %>
            <tbody>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("title") %></td>
                    <td><%= rs.getString("description") %></td>
                    <td><%= rs.getString("status") %></td>
                    <td><%= rs.getString("targetDate") %></td>
                    <td>
                        <a href="edit_to.jsp?id=<%=rs.getString("id") %>" class="btn btn-success btn-sm">Edit</a>
                        <a href="<%=request.getContextPath()%>/DeleteTodoServlet?id=<%=rs.getInt("id") %>" class="btn btn-danger btn-sm"
                          onclick="return confirm('Are you sure you want to delete this todo?');">
                           Delete</a>

                    </td>
                   
                </tr>
                </tbody>
                <%
                 }
                 con.close();
                    } catch (Exception e) 
                    {
                    	e.printStackTrace();
                    }
                %>
        </table>
    </div>
    <br>
    
    <div>
    <input type="button"   value="ADD TO" class="btn btn-outline-danger" onclick="location.href='Addtodo.jsp'">
    <input type="button"  value="Go To Home" style="margin-left:40px;" class="btn btn-outline-danger" onclick="location.href='index.jsp'">
    
    </div>
</body>
</html>
