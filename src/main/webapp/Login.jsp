<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>JSP project</title>
<link href="Login.css" rel="stylesheet">
<link
    href="https://cdn.jsdelivr.net/npm/remixicon@4.3.0/fonts/remixicon.css"
    rel="stylesheet"
/>
</head>
<body>
<%
	HttpSession session2 = request.getSession();
	String user = (String)session2.getAttribute("user");
	if(user !=null)
	{
		response.sendRedirect("Payment.html");
		return;
	}
%>
	<div id="notification">
		<div id="box" value ="<%=(String)request.getAttribute("msg") %>">
		<p>Login Failed!!</p>
		</div>
	</div>
	<div class="container">
	<form id="LoginForm" action="checkaccount" method="post" onsubmit="return validateForm()">
	<div class="text-box">
	<div class="title"><h2>Login</h2></div>
	<div class="contents">
	<div class="field">
	<i class="ri-user-follow-line"></i>
	<input type="text" name="username" placeholder="UserName"></div>
	<div class="field">
	<i class="ri-lock-fill"></i>
	<input type="password" name="pwd" placeholder="Password"></div>
	</div>
	<div class="Button">
		<input type="submit" placeholder="Log in">
	</div>
	<div class="new-page">
	<p>Do not have an account? <a href="Register.jsp">Click Here</a> to Register</p>
	</div>
	</div>
	</form>

	<script>
		var box = document.getElementById("box");
		
		if(box.getAttribute("value")=="failed")
			{
				box.style.display='grid'
				setTimeout(()=>{
					box.style.display='none'
				},5000)
			}
		function validateForm()
		 {
			 var username = document.getElementById("LoginForm").username.value
			 var pwd = document.getElementById("LoginForm").pwd.value
			 if(username==='' || pwd==='')
				 {
				 	alert('Username and password is required')
				 	return false
				 }
			 	return true
		 }

		
	</script>
</body>
</html>