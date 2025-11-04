package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.Supplier;

public class SupplierDAO 
{
	Connection connection=null;

	public boolean saveSupplier(Supplier supplier) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="insert into supplier(name,cname,email,password,mobile,address)values(?,?,?,?,?,?)";
		PreparedStatement statement=connection.prepareStatement(query);
		
		statement.setString(1, supplier.getName());
		statement.setString(2, supplier.getCname());
		statement.setString(3, supplier.getEmail());
		statement.setString(4, supplier.getPassword());
		statement.setString(5, supplier.getMobile());
		statement.setString(6, supplier.getAddress());
		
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

	public boolean checkSupplier(String email, String password) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		
		connection.setAutoCommit(true);
		
		String query="select count(*) from supplier where email=? and password=?";
		
		PreparedStatement statement=connection.prepareStatement(query);
		
		statement.setString(1, email);
		statement.setString(2, password);
		
		ResultSet set=statement.executeQuery();
		int count=0;
		
		if(set.next())
		{
			count=set.getInt(1);
		}
		if(count==1)
		{
			return true;
		}
		else
		{
			return false;
		}
		
	}

	public List<Supplier> getAllSuppliers() throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="select * from supplier";
		
		PreparedStatement statement=connection.prepareStatement(query);
		
		ResultSet set=statement.executeQuery();
		
		List<Supplier> supplierList=new ArrayList<Supplier>();
		
		while(set.next())
		{
			Supplier supplier=new Supplier();
			supplier.setId(set.getInt(1));
			supplier.setName(set.getString(2));
			supplier.setCname(set.getString(3));
			supplier.setEmail(set.getString(4));
			supplier.setMobile(set.getString(6));
			supplier.setAddress(set.getString(7));
			supplierList.add(supplier);
			
		}
		return supplierList;
		
	}

	public Supplier searchSupplier(String email) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		
		String query="select * from supplier where email=?";
		
		PreparedStatement statement=connection.prepareStatement(query);
		
		statement.setString(1, email);
		
		ResultSet set=statement.executeQuery();
		Supplier supplier=new Supplier();
		while(set.next())
		{
			
			supplier.setId(set.getInt(1));
			supplier.setName(set.getString(2));
			supplier.setCname(set.getString(3));
			supplier.setEmail(set.getString(4));
			supplier.setMobile(set.getString(6));
			supplier.setAddress(set.getString(7));

		}
		return supplier;

		
	}
	public Supplier getSupplier(int id) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		
		String query="select * from supplier where id=?";
		
		PreparedStatement statement=connection.prepareStatement(query);
		
		statement.setInt(1, id);
		
		ResultSet set=statement.executeQuery();
		Supplier supplier=new Supplier();
		while(set.next())
		{
			
			supplier.setId(set.getInt(1));
			supplier.setName(set.getString(2));
			supplier.setCname(set.getString(3));
			supplier.setEmail(set.getString(4));
			supplier.setMobile(set.getString(6));
			supplier.setAddress(set.getString(7));

		}
		return supplier;
		
	}

	public boolean updateSupplier(Supplier supplier) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query = "update supplier set mobile=?, address=? WHERE id=?";
	    PreparedStatement statement = connection.prepareStatement(query);

	    statement.setString(1, supplier.getMobile());
	    statement.setString(2, supplier.getAddress());
	    statement.setInt(3, supplier.getId());

	    int count = statement.executeUpdate();
	    if(count==1)
	    {
	    	return true ;
	    }
	    else
	    {
	    	return false;
	    }
		
	}

	public boolean updateSupplierAP(Supplier supplier) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query = "update supplier set name=?, cname=?, email=?, mobile=?, address=? WHERE id=?";
	    PreparedStatement statement = connection.prepareStatement(query);

	    statement.setString(1, supplier.getName());
	    statement.setString(2, supplier.getCname());
	    statement.setString(3, supplier.getEmail());
	    statement.setString(4, supplier.getMobile());
	    statement.setString(5, supplier.getAddress());
	    statement.setInt(6, supplier.getId());


	    int count = statement.executeUpdate();
	    if(count==1)
	    {
	    	return true ;
	    }
	    else
	    {
	    	return false;
	    }

	}

	public boolean deleteSupplierAP(int id) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="delete from supplier where id=?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setInt(1, id);
		int count = statement.executeUpdate();
	    if(count==1)
	    {
	    	return true ;
	    }
	    else
	    {
	    	return false;
	    }
	}

	public Supplier getSupplierByCompany(String searchCompany) throws ClassNotFoundException, SQLException 
	{

		connection=ConnectionManager.getConnection();
		String query="select * from supplier where cname=?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setString(1, searchCompany);
		ResultSet set=statement.executeQuery();
		Supplier supplier=new Supplier();
		if(set.next())
		{
			
			supplier.setId(set.getInt(1));
			supplier.setName(set.getString(2));
			supplier.setCname(set.getString(3));
			supplier.setEmail(set.getString(4));
			supplier.setMobile(set.getString(6));
			supplier.setAddress(set.getString(7));
			
		}
		return supplier;
	}
	
}
