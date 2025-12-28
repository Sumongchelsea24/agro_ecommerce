package com.argo_ecom.service;

public interface KhaltiVerificationService {
	
	boolean verifyPayment(String token, int amount);

}
