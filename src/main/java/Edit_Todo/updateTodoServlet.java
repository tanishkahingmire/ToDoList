package Edit_Todo;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;
import java.io.PrintWriter;

@WebServlet("/updateTodoServlet")
public class updateTodoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public updateTodoServlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        
        int id = Integer.parseInt(request.getParameter("id")); 
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String status = request.getParameter("status");
        String targetDate = request.getParameter("targetDate");

        Connection con = null;
        PreparedStatement st = null;

        try {
            
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ToDoList", "root", "");

            
            String sql = "UPDATE addtodo SET title=?, description=?, status=?, targetDate=? WHERE id=?";
            st = con.prepareStatement(sql);

            
            st.setString(1, title);
            st.setString(2, description);
            st.setString(3, status);
            st.setString(4, targetDate);
            st.setInt(5, id);   

            int rowsUpdated = st.executeUpdate();

            if (rowsUpdated > 0) {
                
                response.sendRedirect("display.jsp");
            } else {
                out.println("<h3 style='color:red;'>Update Failed. Task not found.</h3>");
                out.println("<a href='display.jsp'>Back to List</a>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        } finally {
            try {
                if (st != null) st.close();
                if (con != null) con.close();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}
