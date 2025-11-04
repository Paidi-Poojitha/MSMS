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

@WebServlet("/savemedicineupdate")
public class SaveMedicineUpdate extends HttpServlet 
{
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		Medicine medicine = new Medicine();
        medicine.setId(Integer.parseInt(request.getParameter("id")));
        medicine.setName(request.getParameter("name"));
        medicine.setCategory(request.getParameter("category"));
        medicine.setQuantity(Integer.parseInt(request.getParameter("quantity")));
        medicine.setMfg(Date.valueOf(request.getParameter("mfg")));
        medicine.setExp(Date.valueOf(request.getParameter("exp")));
        medicine.setPrice(Double.parseDouble(request.getParameter("price")));
        medicine.setDesc(request.getParameter("desc"));

        MedicineDAO dao = new MedicineDAO();
        RequestDispatcher dispatcher = request.getRequestDispatcher("updatemedicine.jsp");

        try 
        {
            boolean status = dao.updateMedicine(medicine);

            if (status) 
            {
                dao.commit();
                request.setAttribute("msg", "Medicine updated successfully!");
                // ❌ Don't send medicine object, form will be blank
            } 
            else 
            {
                dao.rollback();
                request.setAttribute("msg", "Update failed. Try again.");
                request.setAttribute("medicine", medicine); // show old values if failed
            }

            dispatcher.forward(request, response);
        }
	 	catch (ClassNotFoundException e) 
	 	{
			
			e.printStackTrace();
		} 
	 	catch (SQLException e) 
	 	{
			
			e.printStackTrace();
		}
	}

}
