package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.MedicineDAO;
import com.model.Medicine;

@WebServlet("/expiryalerts")
public class ExpiryAlerts extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		MedicineDAO dao = new MedicineDAO();
		RequestDispatcher dispatcher=request.getRequestDispatcher("expiryalerts.jsp");
        try 
        {
            // Always fetch expiry within 6 months
        	
            List<Medicine> medicineList = dao.getExpiryAlertMedicines();
            request.setAttribute("medicineList", medicineList);
            dispatcher.forward(request, response);
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
        }
	}

}
