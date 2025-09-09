package addtodo;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;
import java.io.PrintWriter;


/**
 * Servlet implementation class AddTodoServlet
 */
@WebServlet("/AddTodoServlet")
public class AddTodoServlet extends HttpServlet {
	Statement stmt;
	ResultSet rs;
    Connection con;
	String sql;
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AddTodoServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at:").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		PrintWriter out=response.getWriter();
		String title=request.getParameter("title");
		String description=request.getParameter("description");
		String status=request.getParameter("status");
		String targetDate=request.getParameter("targetDate");
		
		try {
		    Class.forName("com.mysql.cj.jdbc.Driver");
		    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ToDoList", "root", "");

		    sql = "INSERT INTO addtodo(title, description, status, targetDate) VALUES(?, ?, ?, ?)";
		    PreparedStatement st = con.prepareStatement(sql);

		    st.setString(1, title);
		    st.setString(2, description);
		    st.setString(3, status);
		    st.setString(4, targetDate);

		    int rowsInserted = st.executeUpdate(); 

		    if (rowsInserted > 0) {
		        
		        response.sendRedirect("display.jsp?msg=Added+Successfully");
		    } else {
		        
		        response.sendRedirect("login.jsp?error=Add+Failed");
		    }
		} catch (Exception e) {
		    e.printStackTrace();
		}

		//doGet(request, response);
	}

}