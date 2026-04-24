<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Check Account Balance</title>

<style>
/* Body styling */
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(to right, #a8edea, #fed6e3);
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    margin: 0;
    padding: 20px;
}

/* Container styling */
.container {
    background-color: #ffffffcc;
    padding: 40px 30px;
    border-radius: 12px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    width: 100%;
    max-width: 400px;
    text-align: center;
}

/* Heading */
.container h2 {
    color: #c0392b;
    margin-bottom: 30px;
}

/* Form inputs */
form input[type="number"] {
    width: 100%;
    padding: 12px 10px;
    margin: 10px 0 20px 0;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 16px;
    transition: 0.3s;
    box-sizing: border-box;
}

form input[type="number"]:focus {
    border-color: #c0392b;
    outline: none;
}

/* Submit button */
form input[type="submit"] {
    background-color: #c0392b;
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
    background-color: #922b21;
    transform: translateY(-2px);
}

/* Display balance message */
.balance-msg {
    margin-top: 20px;
    font-size: 18px;
    color: #27ae60;
    font-weight: bold;
}

/* Responsive adjustments */
@media (max-width: 480px) {
    .container { padding: 30px 20px; }
    form input[type="submit"] { font-size: 14px; padding: 10px; }
}
</style>
</head>
<body>
<div class="container">
    <h2>Check Account Balance</h2>

    <form action="CheckBalanceServlet" method="post">
        <label for="account_no">Account Number:</label>
        <input type="number" name="account_no" id="account_no" placeholder="Enter your account number" required>

        <input type="submit" value="Check Balance">
    </form>

    <%-- Display balance if set from servlet --%>
    <%
        String balanceMsg = (String) request.getAttribute("balanceMsg");
        if(balanceMsg != null) {
    %>
        <p class="balance-msg"><%= balanceMsg %></p>
    <% } %>
</div>
</body>
</html>