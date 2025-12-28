package com.argo_ecom.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.argo_ecom.entity.UserDetail;
import com.argo_ecom.entity.UserRole;
import com.argo_ecom.service.UserDetailService;
import org.springframework.web.bind.annotation.PutMapping;


@RestController
@RequestMapping("/api/user")
public class RestUserController {
	
	@Autowired
	private UserDetailService userDetailService;
	
	@Autowired
	private PasswordEncoder passwordEncoder;
	
	@GetMapping
	public List<UserDetail> getAllUsers(){
		return userDetailService.getAllUsers();
		
	}
	@GetMapping("/{id:\\d+}")
	public UserDetail getUserById(@PathVariable int id){
		return userDetailService.getUserById(id);
		
	}
	
	@GetMapping("/{username:[a-zA-Z]+}")
	public UserDetail getUserByUsername(@PathVariable String username){
		return userDetailService.getUserByUsername(username);
		
	}
	@PostMapping
	public UserDetail saveUserDetail(@RequestBody UserDetail userDetail) {
		if (!userDetail.getPassword().equals(userDetail.getCpassword())) {
			return userDetail;
		}
		userDetail.setPassword(passwordEncoder.encode(userDetail.getPassword()));
		userDetail.setCpassword("");
		UserRole userRole = new UserRole();
		String authority = userDetail.getAuthority();
		userRole.setRole(authority);
		if (authority.equals("ROLE_ADMIN")) {
			userDetail.setEnable("0");
			// admin is deactivated when registered, and varied later
		} else {
			userDetail.setEnable("1");
		}
		// make relational bidirectional
		userRole.setUserDetail(userDetail);
		userDetail.setUserRole(userRole);
		// save user detail which in turn also saves user role

		return userDetailService.saveUser(userDetail);
		 
		
	}
	
	@PutMapping("path/{id}")
	
	public UserDetail updateUserDetail(@PathVariable int id, @RequestBody UserDetail userDetail) {
	    UserDetail updateUser= userDetailService.getUserById(id);
	    updateUser.setFirstName(userDetail.getFirstName());
	    updateUser.setLastName(userDetail.getLastName());
	    if(userDetail.getPassword().equals(userDetail.getPassword())) {
	    updateUser.setPassword(passwordEncoder.encode(userDetail.getPassword()));
	    
	    }
	    
	    UserRole updateRole= updateUser.getUserRole();
	    String authority = userDetail.getAuthority();
		updateRole.setRole(authority);
		if (authority.equals("ROLE_ADMIN")) {
			updateUser.setEnable("0");
			// admin is deactivated when registered, and varied later
		} else {
			userDetail.setEnable("1");
		}
		updateRole.setUserDetail(updateUser);
		userDetail.setUserRole(updateRole);
		
		return userDetailService.saveUser(userDetail);
	
	}
	
	@DeleteMapping("/{id}")
	public UserDetail deleteUser(@PathVariable int id) {
		UserDetail deleteUser= userDetailService.getUserById(id);
		 userDetailService.deleteUser(deleteUser);;
		 
		 return deleteUser;
		
	}

}
