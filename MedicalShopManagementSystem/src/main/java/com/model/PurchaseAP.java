package com.model;

import java.sql.Timestamp;

public class PurchaseAP 
{
	private int id;
    private int medicineId;
    private String medicineName;
    private int quantitySold;
    private double totalCost;
    private String customerEmail;
    private Timestamp purchaseDate;
    
    public PurchaseAP() {
		// TODO Auto-generated constructor stub
	}

	public PurchaseAP(int id, int medicineId, String medicineName, int quantitySold, double totalCost,
			String customerEmail, Timestamp purchaseDate) {
		super();
		this.id = id;
		this.medicineId = medicineId;
		this.medicineName = medicineName;
		this.quantitySold = quantitySold;
		this.totalCost = totalCost;
		this.customerEmail = customerEmail;
		this.purchaseDate = purchaseDate;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getMedicineId() {
		return medicineId;
	}

	public void setMedicineId(int medicineId) {
		this.medicineId = medicineId;
	}

	public String getMedicineName() {
		return medicineName;
	}

	public void setMedicineName(String medicineName) {
		this.medicineName = medicineName;
	}

	public int getQuantitySold() {
		return quantitySold;
	}

	public void setQuantitySold(int quantitySold) {
		this.quantitySold = quantitySold;
	}

	public double getTotalCost() {
		return totalCost;
	}

	public void setTotalCost(double totalCost) {
		this.totalCost = totalCost;
	}

	public String getCustomerEmail() {
		return customerEmail;
	}

	public void setCustomerEmail(String customerEmail) {
		this.customerEmail = customerEmail;
	}

	public Timestamp getPurchaseDate() {
		return purchaseDate;
	}

	public void setPurchaseDate(Timestamp purchaseDate) {
		this.purchaseDate = purchaseDate;
	}
    
    
    
}
