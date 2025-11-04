package com.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.CustomerDAO;
import com.dao.SupplierDAO;
import com.model.Supplier;

@WebServlet("/deletecustomer")
public class DeleteCustomer extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		int id=Integer.parseInt(request.getParameter("id"));
		CustomerDAO dao=new CustomerDAO();
		try 
		{
			boolean status=dao.deleteCustomerAP(id);
			if(status)
			{
				dao.commit();
				RequestDispatcher dispatcher=request.getRequestDispatcher("viewcustomers");
				dispatcher.forward(request, response);
				
			}
			else
			{
				dao.rollback();
				RequestDispatcher dispatcher=request.getRequestDispatcher("viewcustomers");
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
