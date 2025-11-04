package com.controller;

import java.io.IOException;
import java.sql.Date;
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

@WebServlet("/searchpurchasesbydate")
public class SearchPurchasesByDate extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String dateFromstr = request.getParameter("fromDate");
        String dateTostr = request.getParameter("toDate");
        Date dateFrom =Date.valueOf(dateFromstr); // directly from yyyy-MM-dd
        Date dateTo = Date.valueOf(dateTostr);
        PurchaseDAO dao=new PurchaseDAO();
		RequestDispatcher dispatcher=request.getRequestDispatcher("viewpurchases.jsp");
		try 
		{
			List<PurchaseAP> purchase=dao.getPurchasesByDate(dateFrom,dateTo);
			request.setAttribute("purchasesList", purchase);
			dispatcher.forward(request, response);
			
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
