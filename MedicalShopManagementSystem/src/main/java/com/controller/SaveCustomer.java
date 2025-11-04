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
import com.model.Customer;

@WebServlet("/savecustomer")
public class SaveCustomer extends HttpServlet 
{
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		Customer customer=new Customer();
		
		customer.setName(request.getParameter("name"));
		customer.setEmail(request.getParameter("email"));
		customer.setPassword(request.getParameter("password"));
		customer.setMobile(request.getParameter("mobile"));
		customer.setAddress(request.getParameter("address"));
		
		CustomerDAO dao=new CustomerDAO();
		RequestDispatcher dispatcher=request.getRequestDispatcher("register.jsp");
		try
		{
			boolean status=dao.saveCustomer(customer);
			
			if(status)
			{
				dao.commit();
				request.setAttribute("c_status", "Customer registered successfully!!!");
				dispatcher.forward(request, response);
			}
			else
			{
				dao.rollback();
				request.setAttribute("c_status", "Registration failed!!!");
				dispatcher.forward(request, response);
				
			}
		}
		catch (ClassNotFoundException e) 
		{
			e.printStackTrace();	
		} 
		catch (SQLException e) 
		{
			
			e.printStackTrace();
		}
		
		
	}

}
