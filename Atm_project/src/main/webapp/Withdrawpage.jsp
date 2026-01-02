<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Withdraw page</title>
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


.withdraw-container {
    width: 350px;
    padding: 30px;
    background-color: rgba(255, 255, 255, 0.08);
    border-radius: 10px;
    text-align: center;
    box-shadow: 0 28px 35px rgba(0,0,0,0.5);
}


.withdraw-container h1,
.withdraw-container h2,
.withdraw-container p {
    color: white;
    margin-bottom: 19px;
}


.withdraw-container input[type="number"] {
    width: 100%;
    padding: 14px;
    margin-bottom: 20px;
    border-radius: 6px;
    border: none;
    outline: none;
    font-size: 18px;
}


.withdraw-container input[type="submit"] {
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


.withdraw-container input[type="submit"]:hover {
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







<div class="withdraw-container">

<h1>Withdraw</h1>
<form  method="post">
    <input type="hidden" name="action" value="withdraw">
    <input type="number" name="amount" placeholder="Enter amount" step="0.01" required><br><br>
    <input type="submit" value="Withdraw">
</form>



<%@ page import="AtmDao.UserDao" %>
<jsp:useBean id="user" class="Atmbean.UserBean" scope="session" />
<jsp:setProperty name="user" property="*" />

<%
UserDao dao = new UserDao();
String action = request.getParameter("action");

if ("withdraw".equals(action)) {
    double amt = Double.parseDouble(request.getParameter("amount"));
    double currentBalance = user.getBalance();

    if (amt > 0 && amt <= currentBalance) { // check sufficient balance
        double newBalance = currentBalance - amt;
        user.setBalance(newBalance);

        int rows = dao.updateBalance(user.getAccno(), user.getPin(), user.getBalance());
        session.setAttribute("user", user);

        if (rows > 0) {
%>
            <h2 class="success">Withdrawal Successful!</h2>
            <p>Withdrawn Amount: <%= amt %></p>
            <p>New Balance: <%= user.getBalance() %></p>
<%
        } else {
%>
            <h2 class="error">Withdrawal Failed!</h2>
            <p>Please try again.</p>
<%
        }
    } else {
%>
        <h2>Insufficient Balance!</h2>
        <p>Your current balance is: <%= user.getBalance() %></p>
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