package com.controller;

import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.MedicineDAO;
import com.model.Medicine;

@WebServlet("/addmedicine")
public class AddMedicine extends HttpServlet 
{
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
			Medicine medicine=new Medicine();
			
		 	medicine.setId(Integer.parseInt(request.getParameter("id")));
		 	medicine.setName(request.getParameter("name"));
		 	medicine.setCategory(request.getParameter("category"));
		 	medicine.setQuantity(Integer.parseInt(request.getParameter("quantity")));
		 	medicine.setMfg(Date.valueOf(request.getParameter("mfg")));
		 	medicine.setExp(Date.valueOf(request.getParameter("exp")));
		 	medicine.setPrice(Double.parseDouble(request.getParameter("price")));
		 	medicine.setDesc(request.getParameter("desc"));
		 	
		 	MedicineDAO dao=new MedicineDAO();
		 	RequestDispatcher dispatcher=request.getRequestDispatcher("addmedicine.jsp");
		 	try 
		 	{
				boolean status=dao.addMedicine(medicine);
				if(status)
				{
					dao.commit();
					request.setAttribute("status", "added successfully!!!");
					dispatcher.forward(request, response);
				}
				else
				{
					dao.rollback();
					request.setAttribute("status", "adding failed!!!");
					dispatcher.forward(request, response);
				}
			} 
		 	catch (ClassNotFoundException e) 
		 	{
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		 	catch (SQLException e) 
		 	{
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		 	
		 	
	}

}
