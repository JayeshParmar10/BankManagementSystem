package servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

@WebServlet("/AccountDetails")
public class AccountDetailsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int accountNo = Integer.parseInt(request.getParameter("account_no"));
        String message = request.getParameter("message"); // optional message from deposit/withdraw

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bank_management", "root", "Jayesh@1008"
            );

            // Get account details
            PreparedStatement ps = con.prepareStatement(
                    "SELECT account_no ,name, balance, account_type FROM accounts WHERE account_no = ?"
            );
            ps.setInt(1, accountNo);
            ResultSet rs = ps.executeQuery();

            out.println("<!DOCTYPE html>");
            out.println("<html><head><title>Account Details</title>");
            out.println("<style>");
            out.println("body{font-family: Arial,sans-serif; text-align:center; background:#f0f8ff;}");
            out.println(".message{width:90%; max-width:500px; margin:20px auto; padding:15px; border-radius:8px; font-size:16px;}");
            out.println(".message.success{background:#d4edda;color:#155724;border:1px solid #c3e6cb;}");
            out.println(".message.error{background:#f8d7da;color:#721c24;border:1px solid #f5c6cb;}");
            out.println("table{margin:20px auto; border-collapse:collapse; width:80%;}");
            out.println("table, th, td{border:1px solid #2e8b57;}");
            out.println("th, td{padding:10px; text-align:center;}");
            out.println("th{background:#2e8b57;color:white;}");
            out.println("</style>");
            out.println("</head><body>");

            if(rs.next()) {
                String name = rs.getString("name");
                double balance = rs.getDouble("balance");
                String accountType = rs.getString("account_type");

                if(message != null && !message.isEmpty()){
                    out.println("<div class='message success'>" + message + "</div>");
                }

                out.println("<h2>Account Details</h2>");
                out.println("<p><strong>Name:</strong> " + name + "</p>");
                out.println("<p><strong>Account Number:</strong> " + accountNo + "</p>");
                out.println("<p><strong>Account Type:</strong> " + accountType + "</p>");
                out.println("<p><strong>Balance:</strong> $" + balance + "</p>");
                

            /*    // Transaction history
                PreparedStatement tps = con.prepareStatement(
                    "SELECT txn_id, type, amount, transaction_date " +
                    "FROM transactions WHERE account_no = ? ORDER BY transaction_date DESC"
                );
                tps.setInt(1, accountNo);
                ResultSet trs = tps.executeQuery();

                out.println("<h2>Transaction History</h2>");
                out.println("<table><tr><th>ID</th><th>Type</th><th>Amount</th><th>Date</th></tr>");
                while(trs.next()){
                    out.println("<tr>");
                    out.println("<td>" + trs.getInt("transaction_id") + "</td>");
                    out.println("<td>" + trs.getString("type") + "</td>");
                    out.println("<td>$" + trs.getDouble("amount") + "</td>");
                    out.println("<td>" + trs.getTimestamp("transaction_date") + "</td>");
                    out.println("</tr>");
                }
                out.println("</table>");
*/
            } else {
                out.println("<div class='message error'>Error: Account not found!</div>");
            }

            out.println("</body></html>");
            con.close();

        } catch(Exception e) {
            e.printStackTrace(out);
        }
    }
}