<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create Bank Account</title>
<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(to right, #a8edea, #fed6e3);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}

.container {
    background-color: #ffffffcc;
    padding: 40px 30px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    width: 100%;
    max-width: 400px;
    text-align: center;
}

.container h2 {
    color: #2e8b57;
    margin-bottom: 30px;
}

form input[type="text"],
form input[type="number"],
form select {
    width: 100%;
    padding: 12px 10px;
    margin: 10px 0 20px 0;
    border-radius: 8px;
    border: 1px solid #ccc;
    box-sizing: border-box;
    transition: 0.3s;
}

form input[type="text"]:focus,
form input[type="number"]:focus,
form select:focus {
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
}

@media (max-width: 480px) {
    .container {
        padding: 30px 20px;
    }

    form input[type="submit"] {
        font-size: 14px;
        padding: 10px;
    }
}

/* Error message styling */
.error-msg {
    color: red;
    margin-top: -15px;
    margin-bottom: 15px;
    font-size: 14px;
    display: none;
}

/* Remove number input spinners */
input[type=number]::-webkit-inner-spin-button,
input[type=number]::-webkit-outer-spin-button {
    -webkit-appearance: none;
    margin: 0;
}
input[type=number] {
    -moz-appearance: textfield;
}
</style>
<script>
// Validate balance input before submitting
function validateForm() {
    const balanceInput = document.getElementById('balance');
    const errorMsg = document.getElementById('error-msg');
    if(balanceInput.value === "" || parseFloat(balanceInput.value) < 0) {
        errorMsg.style.display = "block";
        return false;
    } else {
        errorMsg.style.display = "none";
        return true;
    }
}
</script>
</head>
<body>
<div class="container">
    <h2>Create Bank Account</h2>
    <form action="CreateAccountServlet" method="post" onsubmit="return validateForm()">
        <label for="name">Name:</label>
        <input type="text" name="name" id="name" placeholder="Your Name" required>

        <label for="address">Address:</label>
        <input type="text" name="address" id="address" placeholder="Your Address" required>

		 <label for="AadharCard No">AadharCard No :</label>
        <input type="number" name="aadharcard" id="address" placeholder="Your AadharCard No" required maxlengh=12>

        <label for="account_type">Account Type:</label>
        <select name="account_type" id="account_type" required>
            <option value="">--Select--</option>
            <option value="Saving">Saving</option>
            <option value="Current">Current</option>
        </select>

        <label for="balance">Initial Balance:</label>
        <input type="number" name="balance" id="balance" placeholder="Enter Amount" step="0.01" min="0" required>
        <div id="error-msg" class="error-msg">Please enter a valid positive amount.</div>

        <input type="submit" value="Create Account">
    </form>
</div>
</body>
</html>