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

import com.dao.MedicineDAO;
import com.model.Medicine;

@WebServlet("/lowstockbythreshold")
public class LowStockByThreshold extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		int threshold=Integer.parseInt(request.getParameter("threshold"));
		MedicineDAO dao=new MedicineDAO();
		RequestDispatcher dispatcher=request.getRequestDispatcher("lowstock.jsp");
		try 
		{
			List<Medicine> lowStocks=dao.getLowStockByThreshold(threshold);
			request.setAttribute("lowStocks", lowStocks);
			dispatcher.forward(request, response);
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
