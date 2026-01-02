<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Deposit page</title>
</head>
<body>



<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, Helvetica, sans-serif;
}


body {
    min-height: 100vh;
    background-color:#0000FF ; 
    display: flex;
    justify-content: center;
    align-items: center;
}

.deposit-container {
    width: 350px;
    padding: 30px;
    background-color: rgba(255, 255, 255, 0.08);
    border-radius: 10px;
    text-align: center;
    box-shadow: 0 28px 35px rgba(0,0,0,0.5);
}


.deposit-container h1,
.deposit-container h2,
.deposit-container p {
    color: white;
    margin-bottom: 19px;
}


.deposit-container input[type="number"] {
    width: 100%;
    padding: 14px;
    margin-bottom: 20px;
    border-radius: 6px;
    border: none;
    outline: none;
    font-size: 18px;
}


.deposit-container input[type="submit"] {
    width: 100%;
    padding: 12px;
    background-color: #FF2E2E; /* Red */
    color: #ffffff;
    border: none;
    border-radius: 6px;
    font-size: 20px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s ease;
    margin-bottom:20px;
    
}


.deposit-container input[type="submit"]:hover {
    background-color: #c62828;
}

.back{

    width: 170px;
    padding: 6px;
    background: #FF2E2E; /* red button */
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 5px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s ease;
    margin-left:55px;
}
.back a {
    text-decoration: none;
    color:white;
    font-size:20px;
}

</style>






<div class="deposit-container">
<h1>Deposit</h1>
<form method="post">
        <input type="hidden" name="action" value="deposit">
        <input type="number" placeholder="Enter amount" name="amount" required>
        <input type="submit" value="Deposit">
    </form>

<%@ page import="AtmDao.UserDao" %>
<jsp:useBean id="user" class="Atmbean.UserBean" scope="session" />
<jsp:setProperty name="user" property="*" />

<%
UserDao dao = new UserDao();
String action = request.getParameter("action"); // "deposit" from form

if ("deposit".equals(action)) {
    String amountStr = request.getParameter("amount");
    
    if (amountStr != null && !amountStr.isEmpty()) {
        double amt = Double.parseDouble(amountStr);

        // Update the user's balance in bean
        double newBalance = user.getBalance() + amt;
        user.setBalance(newBalance);

        // Update balance in database
        int rows = dao.updateBalance(user.getAccno(), user.getPin(), user.getBalance());

        // Refresh session
        session.setAttribute("user", user);

        // Show success message
        if (rows > 0) {
%>
            <h2>Deposit Successful!</h2>
            <p>Deposited Amount: <%= amt %></p>
            <p>New Balance: <%= user.getBalance() %></p>
<%
        } else {
%>
            <h2>Deposit Failed!</h2>
            <p>Please try again.</p>
<%
        }
    } else {
%>
        <h2>Invalid Amount!</h2>
<%
    }
} 

%>

<div class="back">

<a href="Menu.jsp">Back to Menu</a>
</div>
</div>





</body>
</html>