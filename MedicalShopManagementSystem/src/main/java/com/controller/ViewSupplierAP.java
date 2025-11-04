package com.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.SupplierDAO;
import com.model.Supplier;

@WebServlet("/viewsupplierap")
public class ViewSupplierAP extends HttpServlet 
{
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		int id=Integer.parseInt(request.getParameter("id"));
		SupplierDAO dao=new SupplierDAO();
		try 
		{
			Supplier supplier=dao.getSupplier(id);
			RequestDispatcher dispatcher=request.getRequestDispatcher("viewsupplierap.jsp");
			request.setAttribute("supplier", supplier);
			dispatcher.forward(request, response);
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			
			e.printStackTrace();
		}
	}

}
