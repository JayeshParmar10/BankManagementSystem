package servlet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public RegisterServlet() {
        super();

    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		String name= request.getParameter("name");
		String phone = request.getParameter("phone");
		String email= request.getParameter("email");
		String password = request.getParameter("password");
		String confirmpassword = request.getParameter("confirmpassword");
		
		
		response.setContentType("text/html");
		PrintWriter out = response.getWriter();
		
		 try {
	            Class.forName("com.mysql.cj.jdbc.Driver");

	            Connection con = DriverManager.getConnection(
	                "jdbc:mysql://localhost:3306/bank_management", "root", "Jayesh@1008");

	            PreparedStatement ps = con.prepareStatement("INSERT INTO user(name, phone,email, password,confirmpassword) VALUES (?, ?, ?, ?,?)");
	             
	            ps.setString(1, name);
	            ps.setString(2, phone);
	            ps.setString(3, email);
	            ps.setString(4, password);
	            ps.setString(5, confirmpassword);

	            int result = ps.executeUpdate();

	            if (result > 0) {
	                out.println("<h2>Registration Successful!</h2>");
	        		RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
					rd.include(request, response);
			
	                
	            } else {
	                out.println("<h2>Registration Failed!</h2>");
	        		RequestDispatcher rd = request.getRequestDispatcher("register.jsp");
					rd.include(request, response);
			
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	            out.println("<h3>Error: " + e.getMessage() + "</h3>");
	        } 
		
		
	}

}
