<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bank Management System</title>
<style>
/* Global Styles */
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(to right, #a8edea, #fed6e3);
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: flex-start;
    min-height: 100vh;
}

.container {
    background-color: #ffffffcc;
    margin-top: 180px;
    margin-right:180px;
    padding: 40px 30px;
    border-radius: 12px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    width: 90%;
    max-width: 600px;
    text-align: center;
}

h1 {
    color: #2e8b57;
    margin-bottom: 30px;
    font-size: 2em;
}

/* Menu buttons */
.menu a, .menu form button {
    display: inline-block;
    margin: 10px;
    padding: 12px 25px;
    background-color: #4caf50;
    color: white;
    text-decoration: none;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    transition: all 0.3s ease;
    cursor: pointer;
}

.menu a:hover, .menu form button:hover {
    background-color: #2e8b57;
    transform: translateY(-2px);
}

/* Responsive adjustments */
@media (max-width: 480px) {
    h1 {
        font-size: 1.5em;
    }

    .menu a, .menu form button {
        padding: 10px 15px;
        font-size: 14px;
        margin: 5px;
    }
}

form {
    display: inline-block;
}
</style>
</head>
<body>
<div class="container">
    <h1>Welcome to Bank Management System</h1>
    <div class="menu">
        <a href="createAccount.jsp">Create Account</a>
        <a href="deposit.jsp">Deposit</a>
        <a href="withdraw.jsp">Withdraw</a>
        <a href="checkBalance.jsp">Check Balance</a>
        <form action="<%= request.getContextPath() %>/out" method="post">
            <button type="submit">Logout</button>
        </form>
    </div>
</div>
</body>
</html>