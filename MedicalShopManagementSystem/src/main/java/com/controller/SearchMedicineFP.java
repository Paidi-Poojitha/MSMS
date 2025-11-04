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

@WebServlet("/searchmedicinefp")
public class SearchMedicineFP extends HttpServlet 
{
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String name=request.getParameter("search");
		MedicineDAO dao=new MedicineDAO();
		RequestDispatcher dispatcher=request.getRequestDispatcher("viewmedicinesfp.jsp");
		try 
		{
			Medicine medicine=dao.searchMedcine(name);
			request.setAttribute("medicine", medicine);
			dispatcher.forward(request, response);
			
			
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			
			e.printStackTrace();
		}
	}

}
