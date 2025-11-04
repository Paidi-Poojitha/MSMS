package com.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.MedicineDAO;
import com.model.Medicine;


@WebServlet("/purchasemedicine")
public class PurchaseMedicine extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		int id=Integer.parseInt(request.getParameter("id"));
		MedicineDAO dao=new MedicineDAO();
		RequestDispatcher dispatcher=request.getRequestDispatcher("purchasemedicine.jsp");
		try 
		{
			Medicine medicine=dao.getMedicineById(id);
			request.setAttribute("medicine", medicine);
			dispatcher.forward(request, response);
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			e.printStackTrace();
		}
	}

}
