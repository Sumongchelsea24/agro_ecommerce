package com.argo_ecom.service;

import org.springframework.stereotype.Service;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;

import org.springframework.web.client.RestTemplate;

@Service
public class KhaltiVerificationServiceImpl  implements KhaltiVerificationService {

    @Value("${khalti.secret.key}")
    private String secretKey;

    @Override
    public boolean verifyPayment(String token, int amount) {
        String url = "https://khalti.com/api/v2/payment/verify/";

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_FORM_URLENCODED);
        headers.set("Authorization", "Key " + secretKey);

        String body = "token=" + token + "&amount=" + amount;
        HttpEntity<String> request = new HttpEntity<>(body, headers);

        RestTemplate restTemplate = new RestTemplate();

        try {
            ResponseEntity<String> response = restTemplate.exchange(url, HttpMethod.POST, request, String.class);
            return response.getStatusCode() == HttpStatus.OK;
        } catch (Exception e) {
            System.out.println("Khalti verification failed: " + e.getMessage());
            return false;
        }
    }
}
