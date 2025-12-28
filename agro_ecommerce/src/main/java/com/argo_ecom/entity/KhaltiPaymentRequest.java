package com.argo_ecom.entity;

public class KhaltiPaymentRequest {

	private String publicKey;
	private String productIdentity;
	private String productName;
	private int amount; // In paisa (e.g., Rs.100 = 10000 paisa)

	public KhaltiPaymentRequest() {
	}

	public KhaltiPaymentRequest(String publicKey, String productIdentity, String productName, int amount) {
		this.publicKey = publicKey;
		this.productIdentity = productIdentity;
		this.productName = productName;
		this.amount = amount;
	}

	public String getPublicKey() {
		return publicKey;
	}

	public void setPublicKey(String publicKey) {
		this.publicKey = publicKey;
	}

	public String getProductIdentity() {
		return productIdentity;
	}

	public void setProductIdentity(String productIdentity) {
		this.productIdentity = productIdentity;
	}

	public String getProductName() {
		return productName;
	}

	public void setProductName(String productName) {
		this.productName = productName;
	}

	public int getAmount() {
		return amount;
	}

	public void setAmount(int amount) {
		this.amount = amount;
	}
}
