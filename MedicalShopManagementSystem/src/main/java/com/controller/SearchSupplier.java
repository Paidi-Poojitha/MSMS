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

@WebServlet("/searchsupplier")
public class SearchSupplier extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String search=request.getParameter("search");
		SupplierDAO dao=new SupplierDAO();
		
		try
		{
			
			if (search != null && !search.isEmpty()) 
			{
				RequestDispatcher dispatcher=request.getRequestDispatcher("viewsuppliers.jsp");
				try 
				{
			        // Try parsing input as integer → search by ID
			        int id = Integer.parseInt(search);
			        Supplier supplier = dao.getSupplier(id); // single supplier
			        request.setAttribute("supplier", supplier); // pass single supplier
			        dispatcher.forward(request, response);
			        
			    } 
				catch (NumberFormatException e) 
				{
			        // Input is not an integer → search by company name
			        Supplier supplier = dao.getSupplierByCompany(search); 
			        request.setAttribute("supplier", supplier);
			        dispatcher.forward(request, response);
			        
			    }
			}
			else 
			{
			    
			    RequestDispatcher dispatcher = request.getRequestDispatcher("viewsuppliers");
			    dispatcher.forward(request, response);
			}
		}
		catch (ClassNotFoundException e) 
		{
			// TODO: handle exception
		}
		catch (SQLException e) 
		{
			// TODO: handle exception
		}
		

	}

}
