<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Withdraw Money</title>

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
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    width: 90%;
    max-width: 500px;
    text-align: center;
}

.container h2 {
    color: #d35400;
    margin-bottom: 30px;
}

form input[type="number"] {
    width: 100%;
    padding: 12px 10px;
    margin: 10px 0 20px 0;
    border-radius: 8px;
    border: 1px solid #ccc;
    box-sizing: border-box;
    transition: 0.3s;
}

form input[type="number"]:focus {
    border-color: #d35400;
    outline: none;
}

form input[type="submit"] {
    background-color: #d35400;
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
    background-color: #a03e00;
    transform: translateY(-2px);
}

/* Responsive */
@media (max-width: 480px) {
    .container {
        padding: 30px 20px;
    }

    form input[type="submit"] {
        font-size: 14px;
        padding: 10px;
    }
}

/* Error / Success messages */
.message {
    margin-top: 15px;
    font-size: 14px;
    color: red;
}
.success {
    color: green;
}
</style>
</head>
<body>
<div class="container">
    <h2>Withdraw Money</h2>

    <form action="WithdrawServlet" method="Get">
        <label for="account_no">Account Number:</label>
        <input type="number" name="account_no" id="account_no" placeholder="Enter your account number" required>

        <label for="amount">Amount to Withdraw:</label>
        <input type="number" name="amount" id="amount" placeholder="Enter amount" step="0.01" min="0" required>

        <input type="submit" value="Withdraw">
    </form>

    <%
        // Optional: Display messages after withdrawal
        String msg = (String) request.getAttribute("msg");
        if(msg != null) {
    %>
        <p class="message <%= request.getAttribute("success") != null ? "success" : "" %>">
            <%= msg %>
        </p>
    <%
        }
    %>
</div>
</body>
</html>