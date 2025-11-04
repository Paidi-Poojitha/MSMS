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

import com.dao.SupplierDAO;

@WebServlet("/supplierlogin")
public class SupplierLogin extends HttpServlet 
{
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		HttpSession session=request.getSession(true);
		
		SupplierDAO dao=new SupplierDAO();
		try 
		{
			boolean status=dao.checkSupplier(email,password);
			if(status)
			{
				session.setAttribute("email", email);
				response.sendRedirect("supplier.jsp");
			}
			else
			{
				RequestDispatcher dispatcher=request.getRequestDispatcher("login.jsp");
				request.setAttribute("s_status", "Invalid credentials!!!");
				dispatcher.forward(request, response);
			}
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
		
			e.printStackTrace();
		}
	}

}
