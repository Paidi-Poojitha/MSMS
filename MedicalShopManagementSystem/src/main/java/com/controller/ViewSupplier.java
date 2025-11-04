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
import com.model.Supplier;

@WebServlet("/viewsupplier")
public class ViewSupplier extends HttpServlet 
{
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		HttpSession session=request.getSession(true);
		String email=(String)session.getAttribute("email");
		
		SupplierDAO dao=new SupplierDAO();
		
		try 
		{
			Supplier supplier=dao.searchSupplier(email);
			RequestDispatcher dispatcher=request.getRequestDispatcher("viewsupplier.jsp");
			request.setAttribute("supplier", supplier);
			dispatcher.forward(request, response);
			
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

}
