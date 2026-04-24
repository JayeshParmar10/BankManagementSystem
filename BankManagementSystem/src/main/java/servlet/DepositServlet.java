package servlet;


import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

@WebServlet("/Deposit")
public class DepositServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int accountNo = Integer.parseInt(request.getParameter("account_no"));
        double amount = Double.parseDouble(request.getParameter("amount"));
        String name = request.getParameter("name");
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bank_management", "root", "Jayesh@1008"
            );

            // Update balance
            PreparedStatement ps = con.prepareStatement(
            	    "UPDATE accounts SET balance = balance + ? WHERE account_no = ? AND name = ?"
            	);

            ps.setDouble(1, amount);
            ps.setInt(2, accountNo);
            ps.setString(3, name);

            int i = ps.executeUpdate();

            if (i > 0) {
            	out.println("<h2>Deposit Successful!</h2>");
            	out.println("<div>Deposit Successful!</div>");
            	out.println("<div>Amount " + amount + " deposited to Account No: " + accountNo + "</div>");
            	out.println("<div>Account Holder: " + name + "</div>");
            	out.println("<a href='home.jsp' class='btn-home'>Home</a>");
                
                RequestDispatcher rd = request.getRequestDispatcher("msg.jsp");
				rd.include(request, response);
		
            } else {
                out.println("<h3>Error: Account not found!</h3>");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace(out);
        }
    }
}