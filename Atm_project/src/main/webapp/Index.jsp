<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Index page</title>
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
    background:   #0000FF;
    display: flex;
    justify-content: center;
    align-items: center;
}


.form-container {
    background:white;
    padding: 30px 40px;
    width: 350px;
    border-radius: 8px;
    box-shadow: 0 15px 25px rgba(0, 0, 0, 0.0.5);
}


.form-container h1 {
    text-align: center;
    margin-bottom: 25px;
    margin-right:15px;
    color: #FF2E2E;
    text-decoration:underline;
    letter-spacing:2px;
}

.form-group {
    margin-bottom: 18px;
}

.form-group label {
    display: block;
    margin-bottom: 6px;
    color:  #0000FF; /* blue */
    font-weight: bold;
}


.form-group input {
    width: 100%;
    padding: 10px;
    border: 2px solid #1e3799;
    border-radius: 5px;
    font-size: 14px;
    outline: none;
}

.form-group input:focus {
    border-color: #FF2E2E;
}


button {
    width: 100%;
    padding: 12px;
    background: #FF2E2E; /* red */
    color: #ffffff;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s ease;
}

button:hover {
    background: #1e3799; /* blue */
}



</style>

 <div class="form-container">
 <h1>ATM</h1>
<form action="Atmprocesspage.jsp" method="post">
    
    <div class="form-group">
    <label>Account Number</label>
    <input type="text" name="accno" required><br>
    </div>
    <div class="form-group">
    <label>PIN</label>
    <input type="password" name="pin" required><br><br>
    </div>

     <button type="submit">Enter</button>

</form>

</div>


</body>
</html>