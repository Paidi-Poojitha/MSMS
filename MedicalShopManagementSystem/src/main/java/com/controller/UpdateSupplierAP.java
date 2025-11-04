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


@WebServlet("/updatesupplierap")
public class UpdateSupplierAP extends HttpServlet 
{
	

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		Supplier supplier=new Supplier();
		supplier.setId(Integer.parseInt(request.getParameter("id")));
		supplier.setName(request.getParameter("name"));
		supplier.setCname(request.getParameter("cname"));
		supplier.setEmail(request.getParameter("email"));
		supplier.setMobile(request.getParameter("mobile"));
		supplier.setAddress(request.getParameter("address"));
		RequestDispatcher dispatcher=request.getRequestDispatcher("viewsupplierap.jsp");
		
		SupplierDAO dao=new SupplierDAO();
		try 
		{
			boolean status=dao.updateSupplierAP(supplier);
			if(status)
			{
				dao.commit();
				request.setAttribute("supplier", supplier);
				dispatcher.forward(request, response);
			}
			else
			{
				dao.rollback();;
				dispatcher.forward(request, response);
			}
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
						e.printStackTrace();
		}
		
	}

}
