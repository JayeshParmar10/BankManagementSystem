package servlet;

import model.Account;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.*;
import java.sql.Statement;

@WebServlet("/CreateAccountServlet")
public class CreateAccountServlet extends HttpServlet {
    private static List<Account> accounts = new ArrayList<>();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String accountType = request.getParameter("account_type");
        double balance = Double.parseDouble(request.getParameter("balance"));
        String aadharcard = request.getParameter("aadharcard");
        

        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/bank_management", "root", "Jayesh@1008"
            );

            PreparedStatement check = con.prepareStatement(
            	    "SELECT * FROM accounts WHERE name=? AND address=?"
            	);
            	check.setString(1, name);
            	check.setString(2, address);

            	ResultSet rsCheck = check.executeQuery();

            	if (rsCheck.next()) {
            	    out.println("<h3>Account already exists!</h3>");
            	    return;
            	}
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO accounts (name,address, account_type,balance,aadharcard) VALUES (?,?,?, ?,?)"
           ,Statement.RETURN_GENERATED_KEYS );
            

            ps.setString(1, name);
            ps.setString(2, address);
            ps.setString(3, accountType);;
            ps.setDouble(4, balance);
            ps.setString(5, aadharcard);

            int i = ps.executeUpdate();

            
            
            
            if (i > 0) {
               
            	 ResultSet rs = ps.getGeneratedKeys();

            	    if (rs.next()) {
            	        int accNo = rs.getInt(1);

            	        out.println("<h2>Account Created Successfully!</h2>");
            	        out.println("<h3>Your Account Number is: " + accNo + "</h3>");
            	        
            	        RequestDispatcher rd = request.getRequestDispatcher("msg.jsp");
        				rd.include(request, response);
        		
            	    }
            	
            	
            } else {
                out.println("<h3>Error creating account Failed</h3>");
                RequestDispatcher rd = request.getRequestDispatcher("home.jsp");
				rd.include(request, response);
		
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }  }



/* id you need add this <servlet>
    <servlet-name>Register</servlet-name>
    <servlet-class>RegisterServlet</servlet-class>
</servlet>

<servlet-mapping>
    <servlet-name>Register</servlet-name>
    <url-pattern>/register</url-pattern>
</servlet-mapping>

<servlet>
    <servlet-name>Login</servlet-name>
    <servlet-class>LoginServlet</servlet-class>
</servlet>

<servlet-mapping>
    <servlet-name>Login</servlet-name>
    <url-pattern>/login</url-pattern>
</servlet-mapping>*/