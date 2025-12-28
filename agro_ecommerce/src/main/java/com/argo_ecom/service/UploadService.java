package com.argo_ecom.service;

import org.springframework.web.multipart.MultipartFile;


public interface UploadService {
	
public static final String UPLOAD_DIR = "C:\\Users\\Dell\\Documents\\workspace-spring-tools-for-eclipse-4.30.0.RELEASE\\agro_eccommerce";
	
	
	public boolean uploadProductImage(MultipartFile image);

}
