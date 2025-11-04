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
import com.dao.PurchaseDAO;
import com.model.Medicine;

@WebServlet("/purchase")
public class Purchase extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		HttpSession session=request.getSession(false);
		int id = Integer.parseInt(request.getParameter("id"));
		int quantity = Integer.parseInt(request.getParameter("qty"));
		MedicineDAO dao=new MedicineDAO();
		
		try 
		{
			Medicine medicine=dao.getMedicineById(id);
			
			if(quantity<=medicine.getQuantity())
			{
				int updatedQuanity=medicine.getQuantity()-quantity;
				boolean status=dao.updateMedicineAfterPurchase(medicine,updatedQuanity);
				if(status)
				{
					dao.commit();
					PurchaseDAO pdao=new PurchaseDAO();
					double totalCost=quantity*medicine.getPrice();
					String customerEmail = (String) session.getAttribute("email");
					boolean statust=pdao.savePurchase(medicine.getId(),medicine.getName(),quantity,totalCost,customerEmail);
					if(statust)
					{
						pdao.commit();
					}
					else
					{
						pdao.rollback();
					}
					request.setAttribute("medicine", medicine);
		            request.setAttribute("qtyPurchased", quantity);
		            RequestDispatcher dispatcher = request.getRequestDispatcher("purchasesuccess.jsp");
		            dispatcher.forward(request, response);
				}
				else
				{
					dao.rollback();
					RequestDispatcher dispatcher = request.getRequestDispatcher("purchasemedicine.jsp");
                    request.setAttribute("error", "Purchase failed due to DB error. Please try again.");
                   
                    dispatcher.forward(request, response);
					
				}
			}
			else
			{
				RequestDispatcher dispatcher = request.getRequestDispatcher("purchasemedicine.jsp");
				request.setAttribute("medicine", medicine);
                request.setAttribute("error", "Only " + medicine.getQuantity() + " units available. Please enter within stock.");
                
                dispatcher.forward(request, response);
			}
		} 
		catch (ClassNotFoundException | SQLException e) 
		{
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
