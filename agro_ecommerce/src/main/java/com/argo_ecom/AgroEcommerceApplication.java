package com.argo_ecom;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

import com.argo_ecom.controller.CategoryController;

@SpringBootApplication
public class AgroEcommerceApplication {
	
	private final CategoryController categoryController;

    AgroEcommerceApplication(CategoryController categoryController) {
        this.categoryController = categoryController;
    }

	public static void main(String[] args) {
		SpringApplication.run(AgroEcommerceApplication.class, args);
	}
	
	@Bean
	public PasswordEncoder getPasswordEncoder() {
		PasswordEncoder encoder = new BCryptPasswordEncoder();
     	// System.out.println(encoder.encode("sulav21")); 
		return encoder;
	}

}
