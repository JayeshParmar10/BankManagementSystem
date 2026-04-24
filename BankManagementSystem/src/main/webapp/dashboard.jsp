<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // Assume user is logged in and account_no is stored in session
    Integer accountNo = (Integer) session.getAttribute("account_no");

    String name = "";
    double balance = 0;
    String accountType = "";

    if (accountNo != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/bank_management", "root", "Jayesh@1008"
            );

            PreparedStatement ps = con.prepareStatement(
                "SELECTb* from accounts name, balance, account_type FROM accounts WHERE account_no = ?"
            );
            ps.setInt(1, accountNo);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                name = rs.getString("name");
                balance = rs.getDouble("balance");
                accountType = rs.getString("account_type");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Bank Dashboard</title>
</head>
<body>
    <h2>Welcome, <%= name %>!</h2>
    <p>Account Number: <%= accountNo %></p>
    <p>Account Type: <%= accountType %></p>
    <p>Current Balance: <%= balance %></p>
    <hr>

    <h3>Deposit Money</h3>
    <form action="DepositServlet" method="post">
        Amount: <input type="number" name="amount" required>
        <input type="hidden" name="account_no" value="<%= accountNo %>">
        <input type="submit" value="Deposit">
    </form>

    <h3>Withdraw Money</h3>
    <form action="WithdrawServlet" method="post">
        Amount: <input type="number" name="amount" required>
        <input type="hidden" name="account_no" value="<%= accountNo %>">
        <input type="submit" value="Withdraw">
    </form>

    <h3>Check Balance</h3>
    <form action="CheckBalanceServlet" method="post">
        <input type="hidden" name="account_no" value="<%= accountNo %>">
        <input type="submit" value="Refresh Balance">
    </form>
    
    <h3>Transaction History</h3>
<table border="1">
    <tr>
        <th>ID</th>
        <th>Type</th>
        <th>Amount</th>
        <th>Date</th>
    </tr>
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/bank_management", "root", "Jayesh@1008"
        );

        PreparedStatement ps = con.prepareStatement(
            "SELECT transaction_id, type, amount, transaction_date FROM transactions WHERE account_no = ? ORDER BY transaction_date DESC"
        );
        ps.setInt(1, accountNo);
        ResultSet rs = ps.executeQuery();

        while(rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("transaction_id") %></td>
        <td><%= rs.getString("type") %></td>
        <td><%= rs.getDouble("amount") %></td>
        <td><%= rs.getTimestamp("transaction_date") %></td>
    </tr>
<%
        }
        con.close();
    } catch(Exception e) {
        e.printStackTrace();
    }
%>
</table>

</body>
</html>