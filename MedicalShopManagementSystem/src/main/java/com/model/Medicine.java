package com.model;

import java.sql.Date;
import java.util.List;

public class Medicine 
{
	private int id;
	private String name;
	private String category;
	private int quantity;
	private Date mfg;
	private Date exp;
	private double price;
	private String desc;
	
	public Medicine() 
	{
		// TODO Auto-generated constructor stub
	}

	public int getId() 
	{
		return id;
	}

	public void setId(int id) 
	{
		this.id = id;
	}

	public String getName() 
	{
		return name;
	}

	public void setName(String name) 
	{
		this.name = name;
	}

	public String getCategory() 
	{
		return category;
	}

	public void setCategory(String category) 
	{
		this.category = category;
	}

	public int getQuantity() 
	{
		return quantity;
	}

	public void setQuantity(int quantity) 
	{
		this.quantity = quantity;
	}

	public Date getMfg() 
	{
		return mfg;
	}

	public void setMfg(Date mfg) 
	{
		this.mfg = mfg;
	}

	public Date getExp() 
	{
		return exp;
	}

	public void setExp(Date exp) 
	{
		this.exp = exp;
	}

	public double getPrice() 
	{
		return price;
	}

	public void setPrice(double price) 
	{
		this.price = price;
	}

	public String getDesc() 
	{
		return desc;
	}

	public void setDesc(String desc) 
	{
		this.desc = desc;
	}

	
	
	
}
