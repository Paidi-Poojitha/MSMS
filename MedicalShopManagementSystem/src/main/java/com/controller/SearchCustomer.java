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

import com.dao.CustomerDAO;
import com.dao.SupplierDAO;
import com.model.Customer;
import com.model.Supplier;

@WebServlet("/searchcustomer")
public class SearchCustomer extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String search=request.getParameter("search");
		CustomerDAO dao=new CustomerDAO();
		
		try
		{
			
			if (search != null && !search.isEmpty()) 
			{
				RequestDispatcher dispatcher=request.getRequestDispatcher("viewcustomers.jsp");
				try 
				{
			        // Try parsing input as integer → search by ID
			        int id = Integer.parseInt(search);
			        Customer customer = dao.getCustomer(id); // single supplier
			        request.setAttribute("customer", customer); // pass single supplier
			        dispatcher.forward(request, response);
			        
			    } 
				catch (NumberFormatException e) 
				{
			        // Input is not an integer → search by company name
					Customer customer = dao.getCustomerByEmail(search); 
			        request.setAttribute("customer", customer);
			        dispatcher.forward(request, response);
			        
			    }
			}
			else 
			{
			    
			    RequestDispatcher dispatcher = request.getRequestDispatcher("viewcustomerap.jsp");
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
