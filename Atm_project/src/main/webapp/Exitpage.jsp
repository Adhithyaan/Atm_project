<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Exit page</title>
</head>
<body>

<div class="container">
<h1> Thank You !</h1>

<div class="menu-container">
    <a href="Index.jsp">
        <input type="submit" value="Login Again">
    </a>
</div>
</div>


<style>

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
    background: #0000FF;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
}

/* Heading */
h1 {
    color: white;
    margin-bottom: 30px;
    font-size: 45px;
    letter-spacing: 1px;
}

/* Button container */
.menu-container {
    text-align: center;
}

/* Button */
.menu-container input[type="submit"] {
    width: 170px;
    padding: 12px;
    background: #FF2E2E; /* red button */
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s ease;
}

/* Hover effect */
.menu-container input[type="submit"]:hover {
    background: #b71c1c;
}

/* Remove underline */
.menu-container a {
    text-decoration: none;
}






</style>


</body>
</html>