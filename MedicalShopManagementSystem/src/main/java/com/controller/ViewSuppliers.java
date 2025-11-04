package com.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.SupplierDAO;
import com.model.Supplier;

@WebServlet("/viewsuppliers")
public class ViewSuppliers extends HttpServlet 
{
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		SupplierDAO dao=new SupplierDAO();
		RequestDispatcher dispatcher=request.getRequestDispatcher("viewsuppliers.jsp");
		
		try 
		{
			List<Supplier> supplierList=dao.getAllSuppliers();
			request.setAttribute("supplierList", supplierList);
			dispatcher.forward(request, response);
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			
			e.printStackTrace();
		}
		
		
	}

}
