package com.fsp;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

public class checkaccount extends HttpServlet {
	private static final long serialVersionUID = 1L;
  
    public checkaccount() {
    	
        super();
       }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
			
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		
		String username=request.getParameter("username");
		String pwd=request.getParameter("pwd");
		if (username!=null || pwd!=null) {

		try
		{
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/FSPproject","root","purbitamaji12345!!");
			String sql1="SELECT * FROM login WHERE username=? AND pwd=?";
			PreparedStatement stmt = con.prepareStatement(sql1);
			stmt.setString(1,username);
			stmt.setString(2,pwd);
			ResultSet rs = stmt.executeQuery();
			if(rs.next())
			{
				HttpSession session =request.getSession();
				session.setAttribute("user",username);
				response.sendRedirect("Payment.html");
			}
			else
			{
				request.setAttribute("msg", "failed");
				RequestDispatcher dispatcher = request.getRequestDispatcher("Login.jsp");
				dispatcher.forward(request, response);
			}
			stmt.close();con.close();
		}
		catch(Exception ex)
		{
			request.setAttribute("msg","error");
			RequestDispatcher dispatcher = request.getRequestDispatcher("Login.jsp");
			dispatcher.forward(request, response);
			ex.printStackTrace();
		}
		}
	}

}