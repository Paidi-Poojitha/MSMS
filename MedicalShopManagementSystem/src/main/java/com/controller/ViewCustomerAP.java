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
import com.model.Customer;
import com.model.Supplier;

@WebServlet("/viewcustomerap")
public class ViewCustomerAP extends HttpServlet 
{
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
	
		
		int id=Integer.parseInt(request.getParameter("id"));
		CustomerDAO dao=new CustomerDAO();
		RequestDispatcher dispatcher=request.getRequestDispatcher("viewcustomerap.jsp");
		try 
		{
			Customer customer=dao.getCustomer(id);
			request.setAttribute("customer", customer);
			dispatcher.forward(request, response);
			
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

}
