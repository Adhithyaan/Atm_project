<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>login page</title>
</head>
<body>

<%@ page import="AtmDao.UserDao" %>
<jsp:useBean id="user" class="Atmbean.UserBean" scope="session"  />
<jsp:setProperty property="*" name="user" />

<%
out.println("BEAN ACCNO = " + user.getAccno());
out.println("BEAN PIN = " + user.getPin());
%>

<% 

UserDao d = new UserDao();
boolean result = d.pinvalidate(user);
session.setAttribute("user", user);

if(result){
	session.setAttribute("user", user);
    response.sendRedirect("Menu.jsp");
} else {
	response.sendRedirect("Errorloginpage.jsp");
}

%>

</body>
</html>