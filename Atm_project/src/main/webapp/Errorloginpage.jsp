<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Error page</title>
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
    background: #0000FF;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
}


h1 {
    color: white;
    margin-bottom: 30px;
    font-size: 40px;
    letter-spacing: 1px;
}

.menu-container {
    text-align: center;
}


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
    margin-right:30px;
    margin-top:20px;
}


.menu-container input[type="submit"]:hover {
    background: #b71c1c;
}


.menu-container a {
    text-decoration: none;
}



</style>



<div class="container">
<h1>Invalid pin... Please enter correct pin</h1>
</div>
<div class="menu-container">
    <a href="Index.jsp">
        <input type="submit" value="Go back">
    </a>
    </div>
</body>
</html>