<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Menu page</title>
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
    height: 100vh;
    background:  #0000FF;
    display: flex;
    justify-content: center;
    align-items: center;
}


.menu-container {
   
    display: grid;
    grid-template-columns: repeat(2, 1fr); /* 2 buttons per row */
    gap: 100px;
    margin-right:30px;
    margin-bottom:28px;
}


.menu-container a {
    text-decoration: none;
}


.menu-container input[type="submit"] {
    width: 300px;
    padding: 12px;
    background: #FF2E2E; 
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 29px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s ease;
}


.menu-container input[type="submit"]:hover {
    background: #b71c1c;
}



</style>




<div class="menu-container">

<a href="Checkbalancepage.jsp"><input type="Submit" value="Check Balance"  /></a>
<a href="Withdrawpage.jsp"><input type="Submit" value="Withdraw" /></a>
<a href="Depositpage.jsp"><input type="Submit" value="Deposit" /></a>
<a href="Exitpage.jsp"><input type="Submit" value="Exit" /></a>
</div>
</body>
</html>