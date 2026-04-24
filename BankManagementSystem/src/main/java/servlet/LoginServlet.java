package servlet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;


@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
 
	public LoginServlet() {
        super();
  
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		
		response.setContentType("text/html");
		PrintWriter out = response.getWriter();
	
		Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
		try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/bank_management", "root", "Jayesh@1008");

            String query = "SELECT * FROM user WHERE email=? AND password=?";
            ps = con.prepareStatement(query);

            ps.setString(1, email);
            ps.setString(2, password);

            rs = ps.executeQuery();

            if (rs.next()) {
                // Session create
                HttpSession session = request.getSession();
                session.setAttribute("user", email);

                out.println("<h2>Login Successful!</h2>");
                RequestDispatcher rd = request.getRequestDispatcher("home.jsp");
				rd.include(request, response);
		
             //   out.println("<a href='home.jsp'>Go to Welcome Page</a>");
            } else {
                out.println("<h3>Invalid Email or Password</h3>");
        		RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
				rd.include(request, response);
		
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
	
		
	}

	}
	}
