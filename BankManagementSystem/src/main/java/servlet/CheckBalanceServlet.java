package servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

@WebServlet("/CheckBalanceServlet")
public class CheckBalanceServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int accountNo = Integer.parseInt(request.getParameter("account_no"));

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bank_management", "root", "Jayesh@1008"
            );

            PreparedStatement ps = con.prepareStatement(
                    "SELECT name, balance, account_type FROM accounts WHERE account_no = ?"
            );
            ps.setInt(1, accountNo);

            ResultSet rs = ps.executeQuery();

            // Start HTML output
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Account Balance</title>");
            // Include CSS
            out.println("<style>");
            out.println("body { font-family: Arial, sans-serif; text-align: center; background-color: #f0f8ff; padding: 20px; }");
            out.println("h2 { color: #2e8b57; }");
            out.println(".account-info { background-color: #ffffffcc; display: inline-block; padding: 30px 20px; border-radius: 12px; box-shadow: 0 8px 20px rgba(0,0,0,0.2); margin-top: 20px; }");
            out.println(".account-info p { font-size: 18px; margin: 10px 0; }");
            out.println(".btn-home { display: inline-block; padding: 12px 25px; margin-top: 20px; background-color: #2e8b57; color: white; text-decoration: none; font-size: 16px; border-radius: 8px; transition: 0.3s; }");
            out.println(".btn-home:hover { background-color: #27664e; transform: scale(1.05); }");
            out.println("@media (max-width: 480px) { .account-info { padding: 20px 15px; } .btn-home { padding: 10px 20px; font-size: 14px; } }");
            out.println("</style>");
            out.println("</head>");
            out.println("<body>");

            if (rs.next()) {
                String name = rs.getString("name");
                double balance = rs.getDouble("balance");
                String accountType = rs.getString("account_type");

                out.println("<div class='account-info'>");
                out.println("<h2>Account Details</h2>");
                out.println("<p><strong>Name:</strong> " + name + "</p>");
                out.println("<p><strong>Account Number:</strong> " + accountNo + "</p>");
                out.println("<p><strong>Account Type:</strong> " + accountType + "</p>");
                out.println("<p><strong>Balance:</strong> $" + balance + "</p>");
                // Home button
                out.println("<a href='home.jsp' class='btn-home'>Home</a>");
                RequestDispatcher rd = request.getRequestDispatcher("msg.jsp");
				rd.include(request, response);
		

                out.println("</div>");
            } else {
                out.println("<h3 style='color:red;'>Error: Account not found!</h3>");
            }

          
            out.println("</body>");
            out.println("</html>");

            con.close();

        } catch (Exception e) {
            e.printStackTrace(out);
        }
    }
}