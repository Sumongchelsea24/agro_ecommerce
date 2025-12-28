package com.argo_ecom.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class AgroEmailServiceImpl implements AgroEmailService{

	@Autowired
	private JavaMailSender javaMailSender;
	@Override
	public boolean SendEmailMessage(String message, String to, String subject) {
		SimpleMailMessage mailMessage=new SimpleMailMessage();
	    mailMessage.setSubject(subject);
	    mailMessage.setTo(to);
	    mailMessage.setText(message);
	    mailMessage.setFrom("thefeb6th@gmail.com");
	    try {
			
	    	javaMailSender.send(mailMessage);
	    	return true;
		} catch (Exception e) {
			System.out.println("Mail Send Fail!");
		}
	    
		return false;
	}

}
