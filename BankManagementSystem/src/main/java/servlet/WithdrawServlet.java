package servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

@WebServlet("/WithdrawServlet")
public class WithdrawServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int accountNo = Integer.parseInt(request.getParameter("account_no"));
        double amount = Double.parseDouble(request.getParameter("amount"));

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bank_management", "root", "Jayesh@1008"
            );

            // Check current balance
            PreparedStatement ps1 = con.prepareStatement(
                    "SELECT balance FROM accounts WHERE account_no = ?"
            );
            ps1.setInt(1, accountNo);
            ResultSet rs = ps1.executeQuery();

            if (rs.next()) {
                double currentBalance = rs.getDouble("balance");

                if (currentBalance >= amount) {
                    // Withdraw
                    PreparedStatement ps2 = con.prepareStatement(
                            "UPDATE accounts SET balance = balance - ? WHERE account_no = ?"
                    );
                    ps2.setDouble(1, amount);
                    ps2.setInt(2, accountNo);
                    ps2.executeUpdate();

                    	
                    out.println("<h2>Withdrawal Successful!</h2>");
                    out.println("<h3>Amount " + amount + " withdrawn from Account No: " + accountNo + "</h3>");
                    out.println("<h3>Remaining Balance: " + (currentBalance - amount) + "</h3>");
                
                    
                    RequestDispatcher rd = request.getRequestDispatcher("msg.jsp");
    				rd.include(request, response);
    			
                    request.setAttribute("message", "Withdrra successful! added.");
                    request.getRequestDispatcher("AccountDetails").forward(request, response);
                //	response.sendRedirect("dashboard.jsp");

                } else {
                    out.println("<h3>Error: Insufficient balance!</h3>");
                }

            } else {
                out.println("<h3>Error: Account not found!</h3>");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace(out);
        }
    }
}