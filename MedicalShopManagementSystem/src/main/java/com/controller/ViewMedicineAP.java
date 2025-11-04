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

import com.dao.MedicineDAO;
import com.dao.SupplierDAO;
import com.model.Medicine;
import com.model.Supplier;

@WebServlet("/viewmedicineap")
public class ViewMedicineAP extends HttpServlet 
{
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String name=request.getParameter("name");
		
		MedicineDAO dao=new MedicineDAO();
		
		try 
		{
			Medicine medicine=dao.searchMedcine(name);
			RequestDispatcher dispatcher=request.getRequestDispatcher("viewmedicinesap.jsp");
			request.setAttribute("medicine", medicine);
			dispatcher.forward(request, response);
			
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

}
