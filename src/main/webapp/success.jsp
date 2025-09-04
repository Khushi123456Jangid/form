<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <% String fname=request.getParameter("fname"); 
      String lname=request.getParameter("lname"); 
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style>body {
    font-family: 'Arial', sans-serif;
    background-color: #f4f4f4;
    text-align: center;
    padding: 50px;
}

h1 {
    color: #2c3e50;
    margin-bottom: 20px;
}

p {
    color: #7f8c8d;
    font-size: 18px;
}
</style>
</head>
<body>
	<h1>Thank You , <%= fname%> <%= lname %></h1>
	<p>Thanks for registration!</p>
</body>
</html>