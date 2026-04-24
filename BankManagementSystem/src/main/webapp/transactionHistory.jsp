<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ page import="java.sql.*" %>
<%
    // Get account number from session
    Integer accNo = (Integer) session.getAttribute("account_no");
    if(accNo == null) {
        out.println("<p>Please login to see transactions.</p>");
        return;
    }
%>

<h2>Transaction History</h2>
<table>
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
        ps.setInt(1, accNo);
        ResultSet rs = ps.executeQuery();

        while(rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("transaction_id") %></td>
        <td><%= rs.getString("type") %></td>
        <td>$<%= rs.getDouble("amount") %></td>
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