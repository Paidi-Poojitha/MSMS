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

@WebServlet("/savesupplier")
public class SaveSupplier extends HttpServlet 
{
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		Supplier supplier=new Supplier();
		
		supplier.setName(request.getParameter("name"));
		supplier.setCname(request.getParameter("company"));
		supplier.setEmail(request.getParameter("email"));
		supplier.setPassword(request.getParameter("password"));
		supplier.setMobile(request.getParameter("mobile"));
		supplier.setAddress(request.getParameter("address"));
		
		SupplierDAO dao=new SupplierDAO();
		RequestDispatcher dispatcher=request.getRequestDispatcher("register.jsp");
		
		try 
		{
			boolean status=dao.saveSupplier(supplier);
			if(status)
			{
				dao.commit();
				request.setAttribute("s_status", "Supplier registered successfully!!!");
				dispatcher.forward(request, response);
			}
			else
			{
				dao.rollback();
				request.setAttribute("s_status", "Registration failed!!!");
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
