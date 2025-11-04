package com.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.controller.Purchase;
import com.model.Medicine;
import com.model.PurchaseAP;

public class PurchaseDAO 
{
	Connection connection=null;
	public boolean savePurchase(int id, String name, int quantity, double totalCost, String customerEmail) throws ClassNotFoundException, SQLException 
	{
		
		connection=ConnectionManager.getConnection();
		String query="insert into purchase (medicine_id, medicine_name, quantity_sold, total_cost, customer_email, purchase_date) values(?, ?, ?, ?, ?, sysdate())";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setInt(1, id);
		statement.setString(2, name);
		statement.setInt(3, quantity);
		statement.setDouble(4, totalCost);
		statement.setString(5, customerEmail);
		int count =statement.executeUpdate();
		
		if(count==1)
		{
			return true;
		}
		else 
		{
			return false;
		}
	}
	public void commit() throws SQLException 
	{
		connection.commit();
		connection.close();
	}
	public void rollback() throws SQLException 
	{
		connection.rollback();
		connection.close();
		
	}
	public List<PurchaseAP> getallPurchases() throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="select * from purchase";
		PreparedStatement statement=connection.prepareStatement(query);
		ResultSet set=statement.executeQuery();
		List<PurchaseAP> purchasesList=new ArrayList<PurchaseAP>();
		while(set.next())
		{
			PurchaseAP purchase=new PurchaseAP();
			
			purchase.setId(set.getInt(1));
			purchase.setMedicineId(set.getInt(2));
			purchase.setMedicineName(set.getString(3));
			purchase.setQuantitySold(set.getInt(4));
			purchase.setTotalCost(set.getDouble(5));
			purchase.setCustomerEmail(set.getString(6));
			purchase.setPurchaseDate(set.getTimestamp(7));
			
			purchasesList.add(purchase);
			
		}
		
		return purchasesList;
	}
	public PurchaseAP getPurchaseByID(int id) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="select * from purchase where id=?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setInt(1, id);
		ResultSet set=statement.executeQuery();
		PurchaseAP purchase=new PurchaseAP();
		if(set.next())
		{
			
			purchase.setId(set.getInt(1));
			purchase.setMedicineId(set.getInt(2));
			purchase.setMedicineName(set.getString(3));
			purchase.setQuantitySold(set.getInt(4));
			purchase.setTotalCost(set.getDouble(5));
			purchase.setCustomerEmail(set.getString(6));
			purchase.setPurchaseDate(set.getTimestamp(7));
			return purchase;
	    }

	    // ❌ Do not create empty object
	    return null;
		
	}
	public List<PurchaseAP> getPurchasesByDate(Date dateFrom, Date dateTo) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="select * from purchase where purchase_date between ? and ?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setTimestamp(1, Timestamp.valueOf(dateFrom + " 00:00:00"));
		statement.setTimestamp(2, Timestamp.valueOf(dateTo + " 23:59:59"));
	    ResultSet set=statement.executeQuery();
		List<PurchaseAP> purchasesList=new ArrayList<PurchaseAP>();
		while(set.next())
		{
			PurchaseAP purchase=new PurchaseAP();
			
			purchase.setId(set.getInt(1));
			purchase.setMedicineId(set.getInt(2));
			purchase.setMedicineName(set.getString(3));
			purchase.setQuantitySold(set.getInt(4));
			purchase.setTotalCost(set.getDouble(5));
			purchase.setCustomerEmail(set.getString(6));
			purchase.setPurchaseDate(set.getTimestamp(7));
			
			purchasesList.add(purchase);
			
		}
		
		return purchasesList;
	}
	
	
	
}
