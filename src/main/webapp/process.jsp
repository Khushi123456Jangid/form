<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<%
  	String fname=request.getParameter("fname");
	String lname=request.getParameter("lname");
	String email=request.getParameter("email");
	String mobile=request.getParameter("mobile");
	String gender=request.getParameter("gender");
	String dob=request.getParameter("dob");
	String address=request.getParameter("address");
	String city=request.getParameter("city");
	String pin=request.getParameter("pin");
	String state=request.getParameter("state");
	String qualification=request.getParameter("qualification");
	String[] specialization=request.getParameterValues("specialization");
	String password=request.getParameter("password");
	if(fname==null || fname.trim().equals("") ||lname==null || lname.trim().equals("")|| email==null || email.trim().equals("") ||mobile==null || 
			mobile.trim().equals("") || address==null || address.trim().equals("")|| city==null || city.trim().equals("") ||pin==null || pin.trim().equals("") ||
			state==null || state.trim().equals("") || password==null || password.trim().equals("") || gender==null){
					out.print("<h2>Please Fill all the fields!</h2>");
    	
    				out.print("<a href='registration.html'>Go Back!</a>");
	}
	
	else{
		%>
		<!DOCTYPE html>
			<html>
			<head>
			<meta charset="ISO-8859-1">
			<title>Insert title here</title>
			<style type="text/css">
			body {
		    font-family: "Segoe UI", Arial, sans-serif;
		    background-color: #f5f5f5;
		    margin: 0;
		    padding: 20px;
		}
		
		h2 {
		    color: #e74c3c;
		}
		
		p {
		    background-color: #ffffff;
		    padding: 10px;
		    border: 1px solid #ddd;
		    border-radius: 5px;
		    margin: 10px 0;
		}
		
		b {
		    color: #333;
		}
		
		form {
		    margin-top: 20px;
		}
		
		input[type="hidden"] {
		    display: none; 
		}
		
		input[type="submit"] {
		    background-color: #5a9c70;
		    color: white;
		    border: none;
		    border-radius: 5px;
		    padding: 10px 20px;
		    cursor: pointer;
		    transition: background-color 0.3s ease;
		}
		
		input[type="submit"]:hover {
		    background-color: #4a8c60;
		}
					
					</style>
					</head>
				<body>
			    <h2>User Registration Details are : </h2>
    		<p><b>First Name :</b><%= fname %></p>
    		<p><b>Last Name :</b><%= lname %></p>
    		<p><b>Email :</b><%= email %></p>
    		<p><b>Mobile :</b><%= mobile %></p>
    		<p><b>Gender :</b><%= gender %></p>
    		<p><b>Date of Birth :</b><%= dob %></p>
    		<p><b>Address :</b><%= address %></p>
    		<p><b>City :</b><%= city %></p>
    		<p><b>pin :</b><%= pin %></p>
    		<p><b>State :</b><%= state %></p>
    		<p><b>Qualification :</b><%= qualification %></p>
    		<p><b>Specialization :</b><% if(specialization != null && specialization.length > 0){
                for(String s : specialization){
                    out.print(" - " + s + "<br/>");
                }
            } else {
                out.print("None selected");
            } %></p>
    		<p><b>password :</b><%= password %></p>
    		<form action="success.jsp" method="post">
    			<input type="hidden" name="fname" value="<%= fname%>"/>
    			<input type="hidden" name="lname" value="<%= lname%>"/>
    			<input type="submit" value="Continue"/>
    		</form>
			</body>
			</html>
		<%
	}
%>