<%@ page import="jakarta.servlet.*" %>
<%@ page import="jakarta.servlet.http.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.sql.*" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Project4 | RegisterPage</title>
<link rel="stylesheet" href="Register.css">
</head>
<body>
<div class="container">
	<div class="background">
	
	</div>
	<form id="regForm" action="Register.jsp" method="post" onsubmit="return validateForm()">
		<div class="title">
			<h2>Registration</h2>
		</div>
		<div class="form-field">
		<input type='text' name="fullname" placeholder='Fullname'>
		</div>
		<div class="form-field">
		<input type='email'name="username" placeholder='Username'>
		</div>
		<div class="form-field">
		<input type='number' name="account" placeholder='Account Number'>
		</div>
		<div class="form-field">
		<input type='number' name="cvv" placeholder='CVV'>
		</div>
		<div class="form-field">
		<input type='password' name="pwd" placeholder='Password'>
		</div>
		<div class="form-field">
		<input type='password' name="cnf" placeholder='confirm Password'>
		</div>
		<div class="button-field">
			<input type='submit' value='Register'>
		</div>
		<p>If you have an existing account <a href="Login.jsp">click now</a> account is created</p>
	
	</form>
	</div>
<%
	String fullname= request.getParameter("fullname");
	String username= request.getParameter("username");
	String account= request.getParameter("account");
	String cvv= request.getParameter("cvv");
	String pwd= request.getParameter("pwd");
	String cnf= request.getParameter("cnf");
	
	System.out.println(fullname+" "+username+" "+account+" "+ cvv +" "+ pwd+" "+cnf);
	try
	{
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/FSPproject","root","purbitamaji12345!!");
		
		String sql1="INSERT INTO register(fullname, username,account,cvv,pwd) VALUES(?,?,?,?,?)";
		PreparedStatement stmt = con.prepareStatement(sql1);
		stmt.setString(1,fullname);
		stmt.setString(2,username);
		stmt.setString(3,account);
		stmt.setString(4,cvv);
		stmt.setString(5,pwd);
		stmt.executeUpdate();
		
		String sql2="INSERT INTO login(username, pwd) VALUES(?,?)";
		PreparedStatement stmt2 = con.prepareStatement(sql2);
		stmt2.setString(1,username);
		stmt2.setString(2,pwd);
		stmt2.executeUpdate();
		stmt.close();stmt2.close();con.close();
		
		response.sendRedirect("Login.jsp");
	}
	catch(Exception ex)
	{
		ex.printStackTrace();
	}
		
%>
<script>
	function validateForm()
	{
		var fullname= document.getElementById("regForm").fullname.value
		var username= document.getElementById("regForm").username.value
		var acoount= document.getElementById("regForm").account.value
		var cvv= document.getElementById("regForm").cvv.value
		var pwd= document.getElementById("regForm").pwd.value
		var cnf= document.getElementById("regForm").cnf.value
		
		if (fullname==='' || username==='' || cvv==='' || account===''|| pwd==='' || cnf==='')
		{
			alert("All fields are required")
			return false
		}
		if (pwd!=cnf)
		{
			alert("Password didn't match")
			return false
		}
		
		return true
	}
</script>
</body>
</html>