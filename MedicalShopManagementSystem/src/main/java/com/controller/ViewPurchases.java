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

import com.dao.PurchaseDAO;
import com.model.PurchaseAP;

@WebServlet("/viewpurchases")
public class ViewPurchases extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		PurchaseDAO dao=new PurchaseDAO();
		try 
		{
			List<PurchaseAP> purchasesList=dao.getallPurchases();
			request.setAttribute("purchasesList", purchasesList);
			RequestDispatcher dispatcher = request.getRequestDispatcher("viewpurchases.jsp");
			dispatcher.forward(request, response);
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}

}
