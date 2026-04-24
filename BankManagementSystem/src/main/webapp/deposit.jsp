<%@ page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Deposit Money</title>

<style>
body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	 background: linear-gradient(to right, #a8edea, #fed6e3);
   display: flex;
	justify-content: center;
	align-items: flex-start;
	min-height: 100vh;
	margin: 0;
	padding-top: 50px;
}

.container {
	background-color: #ffffffcc;
	padding: 40px 30px;
	border-radius: 12px;
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
	width: 90%;
	max-width: 600px;
	text-align: center;
}

.container h2 {
	color: #2e8b57;
	margin-bottom: 30px;
}

form input[type="number"], form select {
	width: 100%;
	padding: 12px 10px;
	margin: 10px 0 20px 0;
	border-radius: 8px;
	border: 1px solid #ccc;
	box-sizing: border-box;
	transition: 0.3s;
}

form input[type="number"]:focus, form select:focus {
	border-color: #2e8b57;
	outline: none;
}

form input[type="submit"] {
	background-color: #2e8b57;
	color: white;
	padding: 12px 20px;
	border: none;
	border-radius: 8px;
	cursor: pointer;
	width: 100%;
	font-size: 16px;
	transition: 0.3s;
}

form input[type="submit"]:hover {
	background-color: #27664e;
	transform: translateY(-2px);
}

/* Transaction Table */
table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 30px;
}

table, th, td {
	border: 1px solid #2e8b57;
}

th, td {
	padding: 10px;
	text-align: center;
}

th {
	background-color: #2e8b57;
	color: white;
}

/* Responsive */
@media ( max-width : 480px) {
	.container {
		padding: 30px 20px;
	}
	form input[type="submit"] {
		font-size: 14px;
		padding: 10px;
	}
}
</style>
</head>
<body>
	<div class="container">
		<h2>Deposit Money</h2>
		<form action="/BankManagementSystem/Deposit" method="post">
			<label for="account_no">Account Number:</label> 
			<input type="number" name="account_no" id="account_no" placeholder="Enter your account number" required> 
			
			<label for="amount">Amount to Deposit:</label> 
			<input type="number" name="amount" id="amount" placeholder="Enter amount" step="0.01"min="0" required>
			
			
			  <input type="submit" value="Deposit">
		</form>

		<%
		String accNoParam = request.getParameter("account_no");
		if (accNoParam != null && !accNoParam.isEmpty()) {
			int accNo = Integer.parseInt(accNoParam);

			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bank_management", "root",
				"Jayesh@1008");

				PreparedStatement ps = con.prepareStatement("SELECT transaction_id, type, amount, transaction_date "
				+ "FROM transactions WHERE account_no = ? ORDER BY transaction_date DESC");
				ps.setInt(1, accNo);
				ResultSet rs = ps.executeQuery();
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
			while (rs.next()) {
			%>
			<tr>
				<td><%=rs.getInt("transaction_id")%></td>
				<td><%=rs.getString("type")%></td>
				<td>$<%=rs.getDouble("amount")%></td>
				<td><%=rs.getTimestamp("transaction_date")%></td>
			</tr>
			<%
			}
			con.close();
			} catch (Exception e) {
			e.printStackTrace();
			}
			}
			%>
			</div>
</body>
</html>