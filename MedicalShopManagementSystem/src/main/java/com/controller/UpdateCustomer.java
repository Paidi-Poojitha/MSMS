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
import com.model.Customer;
import com.model.Supplier;


@WebServlet("/updatecustomer")
public class UpdateCustomer extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		Customer customer=new Customer();
		customer.setId(Integer.parseInt(request.getParameter("id")));
		customer.setName(request.getParameter("name"));
		customer.setEmail(request.getParameter("email"));
		customer.setMobile(request.getParameter("mobile"));
		customer.setAddress(request.getParameter("address"));
		RequestDispatcher dispatcher=request.getRequestDispatcher("viewcustomer.jsp");
		
		CustomerDAO dao=new CustomerDAO();
		try 
		{
			boolean status=dao.updateCustomer(customer);
			if(status)
			{
				dao.commit();
				request.setAttribute("customer", customer);
				dispatcher.forward(request, response);
			}
			else
			{
				dao.rollback();
				dispatcher.forward(request, response);
			}
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
						e.printStackTrace();
		}
		
	}

}
