
package com.argo_ecom.controller;

import java.security.Principal;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.argo_ecom.entity.UserDetail;
import com.argo_ecom.service.UserDetailService;

import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

@Controller
@RequestMapping("/admin/settings")
public class AdminSettingsController {

	@Autowired
	private UserDetailService userDetailService;

	@Autowired
	private BCryptPasswordEncoder passwordEncoder;

	@GetMapping
	public String showSettings(Model model, Principal principal) {
		String username = principal.getName();
		UserDetail user = userDetailService.getUserByUsername(username);
		model.addAttribute("user", user);
		return "admin/admin_settings";
	}

	@PostMapping("/updateProfile")
	public String updateProfile(@ModelAttribute UserDetail updatedUser, Principal principal,
			RedirectAttributes redirectAttrs) {
		UserDetail currentUser = userDetailService.getUserByUsername(principal.getName());

		currentUser.setUsername(updatedUser.getUsername());
		currentUser.setEmail(updatedUser.getEmail());

		if (updatedUser.getPassword() != null && !updatedUser.getPassword().isEmpty()) {
			currentUser.setPassword(passwordEncoder.encode(updatedUser.getPassword()));
		}

		userDetailService.saveUser(currentUser);
		redirectAttrs.addFlashAttribute("success", "Profile updated successfully!");
		return "redirect:/admin/settings";
	}
}
