<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Check balance page</title>
</head>
<body>
<%@ page import="AtmDao.UserDao" %>
<%@ page import="Atmbean.UserBean" %>
<jsp:useBean id="user" class="Atmbean.UserBean" />
<jsp:setProperty property="*" name="user" />

<%
UserBean u = (UserBean) session.getAttribute("user");

%>
<div class="container">
<h1>Balance Amount</h1>

<div class="balance-box">
     ₹ <%= u.getBalance() %>
</div>

<div class="menu-container">
    <a href="Menu.jsp">
        <input type="submit" value="Back to Menu">
    </a>
</div>
</div>

<style>
* <style>
/* Reset */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, Helvetica, sans-serif;
}

/* Page background */
body {
    height: 100vh;
    background:  #0000FF;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
}

/* Heading */
h1 {
    color: white;
    margin-bottom: 20px;
    letter-spacing: 1px;
    font-size: 50px;
}

/* Balance display box */
.balance-box {
    
    color: white;
    font-size: 40px;
    font-weight: bold;
    padding: 20px 40px;
    margin-bottom: 30px;
    min-width: 280px;
    text-align: center;
}

/* Button container */
.menu-container {
    text-align: center;
}

/* Button */
.menu-container input[type="submit"] {
    width: 180px;
    padding: 12px;
    background:#FF2E2E ; /* red button */
    color: #ffffff;
    border: none;
    border-radius: 6px;
    font-size: 22px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s ease;
}

/* Hover */
.menu-container input[type="submit"]:hover {
    background: #b71c1c;
}

/* Remove anchor underline */
.menu-container a {
    text-decoration: none;
}
.container{
margin-bottom:50px;
margin-right:24px;
}
</style>



</style>

</body>
</html>