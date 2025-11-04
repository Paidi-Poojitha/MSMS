package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.Medicine;

public class MedicineDAO 
{
	Connection connection=null;

	public boolean addMedicine(Medicine medicine) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="insert into medicine(id,name,category,quantity,manufacturing_date,expiry_date,price,description) values(?,?,?,?,?,?,?,?)";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setInt(1, medicine.getId());
		statement.setString(2, medicine.getName());
		statement.setString(3, medicine.getCategory());
		statement.setInt(4, medicine.getQuantity());
		statement.setDate(5, medicine.getMfg());
		statement.setDate(6, medicine.getExp());
		statement.setDouble(7, medicine.getPrice());
		statement.setString(8, medicine.getDesc());
		
		int count=statement.executeUpdate();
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

	public List<Medicine> getAllMedicines() throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="select * from medicine";
		PreparedStatement statement=connection.prepareStatement(query);
		ResultSet set=statement.executeQuery();
		List<Medicine> medicineList=new ArrayList<Medicine>();
		while(set.next())
		{
			Medicine medicine=new Medicine();
			medicine.setId(set.getInt(1));
			medicine.setName(set.getString(2));
			medicine.setCategory(set.getString(3));
			medicine.setQuantity(set.getInt(4));
			medicine.setMfg(set.getDate(5));
			medicine.setExp(set.getDate(6));
			medicine.setPrice(set.getDouble(7));
			medicine.setDesc(set.getString(8));
			
			medicineList.add(medicine);
		}
		
		return medicineList;
	}

	public Medicine getMedicineById(int id) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="select * from medicine where id=?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setInt(1, id);
		ResultSet set=statement.executeQuery();
		Medicine medicine=new Medicine();
		if(set.next())
		{
			
			medicine.setId(set.getInt("id"));
            medicine.setName(set.getString("name"));
            medicine.setCategory(set.getString("category"));
            medicine.setQuantity(set.getInt("quantity"));
            medicine.setMfg(set.getDate("manufacturing_date"));
            medicine.setExp(set.getDate("expiry_date"));
            medicine.setPrice(set.getDouble("price"));
            medicine.setDesc(set.getString("description"));
            
		}
		return medicine;
	}

	public boolean updateMedicine(Medicine medicine) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		
		String query="update medicine set name=?,category=?,quantity=?,manufacturing_date=?,expiry_date=?,price=?,description=? where id=?";

		PreparedStatement statement=connection.prepareStatement(query);
		statement.setString(1, medicine.getName());
		statement.setString(2, medicine.getCategory());
		statement.setInt(3, medicine.getQuantity());
		statement.setDate(4, medicine.getMfg());
		statement.setDate(5, medicine.getExp());
		statement.setDouble(6, medicine.getPrice());
		statement.setString(7, medicine.getDesc());
		statement.setInt(8, medicine.getId());
		
		int count=statement.executeUpdate();
		if(count==1)
		{
			return true;
		}
		else
		{
			return false;
		}
		
	}

	public Medicine searchMedcine(String name) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="select * from medicine where name=?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setString(1, name);
		ResultSet set=statement.executeQuery();
		Medicine medicine=new Medicine();
		if(set.next())
		{
			medicine.setId(set.getInt("id"));
            medicine.setName(set.getString("name"));
            medicine.setCategory(set.getString("category"));
            medicine.setQuantity(set.getInt("quantity"));
            medicine.setMfg(set.getDate("manufacturing_date"));
            medicine.setExp(set.getDate("expiry_date"));
            medicine.setPrice(set.getDouble("price"));
            medicine.setDesc(set.getString("description"));
		}
		return medicine;
		
	}

	public boolean updateMedicineAfterPurchase(Medicine medicine, int updatedQuanity) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="update medicine set quantity=? where id=?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setInt(1, updatedQuanity);
		statement.setInt(2, medicine.getId());
		int count=statement.executeUpdate();
		if(count==1)
		{
			return true;
		}
		else
		{
			return false;
		}
		
		
	}

	public boolean updateMedicineAP(Medicine medicine) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="update medicine set name = ?, category = ?, manufacturing_date = ?, expiry_date = ?, price = ?, description = ? where id = ?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setString(1, medicine.getName());
		statement.setString(2, medicine.getCategory());
		statement.setDate(3, medicine.getMfg());
		statement.setDate(4, medicine.getExp());
		statement.setDouble(5, medicine.getPrice());
		statement.setString(6, medicine.getDesc());
		statement.setInt(7, medicine.getId());
		int count=statement.executeUpdate();
		if(count==1)
		{
			return true;
		}
		else
		{
			return false;
		}
		
	}

	public boolean deleteMedicineAP(int id) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="delete from medicine where id=?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setInt(1, id);
		int count=statement.executeUpdate();
		if(count==1)
		{
			return true;
		}
		else
		{
			return false;
		}
	}

	public List<Medicine> getLowStock() throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="select * from medicine where quantity < 10";
		PreparedStatement statement=connection.prepareStatement(query);
		ResultSet set=statement.executeQuery();
		List<Medicine> medicineList=new ArrayList<Medicine>();
		while(set.next())
		{
			Medicine medicine=new Medicine();
			medicine.setId(set.getInt(1));
			medicine.setName(set.getString(2));
			medicine.setCategory(set.getString(3));
			medicine.setQuantity(set.getInt(4));
			medicine.setMfg(set.getDate(5));
			medicine.setExp(set.getDate(6));
			medicine.setPrice(set.getDouble(7));
			medicine.setDesc(set.getString(8));
			
			medicineList.add(medicine);
		}
		
		return medicineList;
	}

	public List<Medicine> getLowStockByThreshold(int threshold) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="select * from medicine where quantity < ?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setInt(1, threshold);
		ResultSet set=statement.executeQuery();
		List<Medicine> medicineList=new ArrayList<Medicine>();
		while(set.next())
		{
			Medicine medicine=new Medicine();
			medicine.setId(set.getInt(1));
			medicine.setName(set.getString(2));
			medicine.setCategory(set.getString(3));
			medicine.setQuantity(set.getInt(4));
			medicine.setMfg(set.getDate(5));
			medicine.setExp(set.getDate(6));
			medicine.setPrice(set.getDouble(7));
			medicine.setDesc(set.getString(8));
			
			medicineList.add(medicine);
		}
		
		return medicineList;
	}

	public List<Medicine> getExpiryAlertMedicines() throws SQLException, ClassNotFoundException 
	{
	    Connection connection = ConnectionManager.getConnection();
	    String query = "SELECT * FROM medicine WHERE expiry_date <= DATE_ADD(CURDATE(), INTERVAL 6 MONTH)";
	    PreparedStatement statement = connection.prepareStatement(query);
	    ResultSet set=statement.executeQuery();
	    List<Medicine> medicineList = new ArrayList<Medicine>();
	

		while(set.next())
		{
			Medicine medicine=new Medicine();
			medicine.setId(set.getInt("id"));
            medicine.setName(set.getString("name"));
            medicine.setCategory(set.getString("category"));
            medicine.setQuantity(set.getInt("quantity"));
            medicine.setMfg(set.getDate("manufacturing_date"));
            medicine.setExp(set.getDate("expiry_date"));
            medicine.setPrice(set.getDouble("price"));
            medicine.setDesc(set.getString("description"));
            
            medicineList.add(medicine);
		}
		
	    return medicineList;
	}

	public List<Medicine> getMedicinesExpiringWithinDays(int days) throws ClassNotFoundException, SQLException
	{
		Connection connection = ConnectionManager.getConnection();
	    String query = "SELECT * FROM medicine WHERE DATEDIFF(expiry_date, CURDATE()) <= ?";
	    
	    PreparedStatement statement = connection.prepareStatement(query);
	    
	    statement.setInt(1, days);
	    ResultSet set=statement.executeQuery();
	    List<Medicine> medicineList = new ArrayList<Medicine>();
	

		while(set.next())
		{
			Medicine medicine=new Medicine();
			medicine.setId(set.getInt("id"));
            medicine.setName(set.getString("name"));
            medicine.setCategory(set.getString("category"));
            medicine.setQuantity(set.getInt("quantity"));
            medicine.setMfg(set.getDate("manufacturing_date"));
            medicine.setExp(set.getDate("expiry_date"));
            medicine.setPrice(set.getDouble("price"));
            medicine.setDesc(set.getString("description"));
            
            medicineList.add(medicine);
		}
		
	    return medicineList;
	}

	
	
}
