package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.Customer;

public class CustomerDAO 
{
	Connection connection=null;

	public boolean saveCustomer(Customer customer) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		
		String query="insert into customer(name,email,password,mobile,address) values(?,?,?,?,?)";
		
		PreparedStatement statement=connection.prepareStatement(query);
		
		statement.setString(1, customer.getName());
		statement.setString(2, customer.getEmail());
		statement.setString(3, customer.getPassword());
		statement.setString(4, customer.getMobile());
		statement.setString(5, customer.getAddress());
		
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

	public boolean checkCustomer(String email, String password) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		
		connection.setAutoCommit(true);
		
		
		String query="select count(*) from customer where email=? and password=?";
		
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

	public List<Customer> getAllCustomers() throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		
		String query="select * from customer";
		
		PreparedStatement statement=connection.prepareStatement(query);
		
		
		ResultSet set=statement.executeQuery();
		
		List<Customer> customerList=new ArrayList<Customer>();
		
		while(set.next())
		{
			Customer customer=new Customer();
			customer.setId(set.getInt(1));
			customer.setName(set.getString(2));
			customer.setEmail(set.getString(3));
			customer.setMobile(set.getString(5));
			customer.setAddress(set.getString(6));
			
			customerList.add(customer);	
		}
		
		return customerList;
	}

	public Customer searchCustomer(String email) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="select * from customer where email=?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setString(1, email);
		ResultSet set=statement.executeQuery();
		Customer customer=new Customer();
		if(set.next())
		{
			customer.setId(set.getInt(1));
			customer.setName(set.getString(2));
			customer.setEmail(set.getString(3));
			customer.setMobile(set.getString(5));
			customer.setAddress(set.getString(6));
		}
		
		return customer;
	}

	public Customer getCustomer(int id) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="select * from customer where id=?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setInt(1, id);
		ResultSet set=statement.executeQuery();
		Customer customer=new Customer();
		if(set.next())
		{
			customer.setId(set.getInt(1));
			customer.setName(set.getString(2));
			customer.setEmail(set.getString(3));
			customer.setMobile(set.getString(5));
			customer.setAddress(set.getString(6));
		}
		return customer;
	}

	public boolean updateCustomer(Customer customer) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="update customer set mobile=?, address=? WHERE id=?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setString(1, customer.getMobile());
		statement.setString(2, customer.getAddress());
		statement.setInt(3, customer.getId());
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

	public boolean updateCustomerAP(Customer customer) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="update customer set name = ?, email = ?, mobile = ?, address = ? where id = ?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setString(1, customer.getName());
		statement.setString(2, customer.getEmail());
		statement.setString(3, customer.getMobile());
		statement.setString(4, customer.getAddress());
		statement.setInt(5, customer.getId());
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

	public boolean deleteCustomerAP(int id) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="delete from customer where id=?";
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

	public Customer getCustomerByEmail(String search) throws ClassNotFoundException, SQLException 
	{
		connection=ConnectionManager.getConnection();
		String query="select * from customer where email=?";
		PreparedStatement statement=connection.prepareStatement(query);
		statement.setString(1, search);
		ResultSet set=statement.executeQuery();
		Customer customer=new Customer();
		if(set.next())
		{
			customer.setId(set.getInt(1));
			customer.setName(set.getString(2));
			customer.setEmail(set.getString(3));
			customer.setMobile(set.getString(5));
			customer.setAddress(set.getString(6));
		}
		return customer;
	}
	
}
