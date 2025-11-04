package com.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.PurchaseDAO;
import com.model.PurchaseAP;

@WebServlet("/searchpurchasebyid")
public class SearchPurchaseById extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		int id=Integer.parseInt(request.getParameter("tid"));
		PurchaseDAO dao=new PurchaseDAO();
		RequestDispatcher dispatcher=request.getRequestDispatcher("viewpurchases.jsp");
		try 
		{
			PurchaseAP purchase=dao.getPurchaseByID(id);
			if (purchase != null) 
			{
			    request.setAttribute("purchase", purchase);
			} 
			else 
			{
			    request.setAttribute("purchase", null); // so JSP shows "No transactions found"
			}
			dispatcher.forward(request, response);
			
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
