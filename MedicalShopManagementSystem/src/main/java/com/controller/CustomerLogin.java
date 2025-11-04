package com.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.CustomerDAO;


@WebServlet("/customerlogin")
public class CustomerLogin extends HttpServlet 
{
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		HttpSession session=request.getSession(true);
		CustomerDAO dao=new CustomerDAO();
		try 
		{
			boolean status=dao.checkCustomer(email,password);
			if(status)
			{
				session.setAttribute("email",email);
				response.sendRedirect("customer.jsp");
			}
			else
			{
				RequestDispatcher dispatcher=request.getRequestDispatcher("login.jsp");
				request.setAttribute("c_status", "Invalid credentials!!!");
				dispatcher.forward(request, response);
			}
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	
}
