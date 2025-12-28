package com.argo_ecom.controller;

import java.security.Principal;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.argo_ecom.entity.UserDetail;
import com.argo_ecom.service.UserDetailService;

@Controller
public class AdminController {

	@Autowired
	private UserDetailService userDetailService;

	@GetMapping("admin/dashboard")
	public String openDashboard(Principal principal, Model model) {
		// principal objects stores a name of user from current session

		model.addAttribute("title", "Admin Dashboard");

		model.addAttribute("username", principal.getName());

		return "admin/dashboard";

	}

	@GetMapping("/admin/users/view")
	public String manageUser(Principal p, Model model) {
		model.addAttribute("title", "User Management");
		model.addAttribute("username", p.getName());
		model.addAttribute("user_list", userDetailService.getAllUsers());
		return "admin/users";
	}

	@GetMapping("/admin/user/detail/{id}")
	public String getUserDetailPopup(@PathVariable("id") int id, Model model) {
		UserDetail user = userDetailService.getUserById(id); // you should have this method
		model.addAttribute("user", user);
		return "admin/fragments/user_detail_modal"; // JSP fragment path
	}
	
	@GetMapping("/admin/user/edit/{id}")
    public String editUserForm(@PathVariable("id") int id, Model model) {
        UserDetail user = userDetailService.getUserById(id);
        model.addAttribute("user", user);
        return "admin/edit_user"; 
    }

    @PostMapping("/admin/user/update")
    public String updateUser(@ModelAttribute("user") UserDetail user, RedirectAttributes redirectAttributes) {
        userDetailService.updateUser(user);
        redirectAttributes.addFlashAttribute("msg", "User updated successfully!");
        return "redirect:/admin/users/view";
    }

    @PostMapping("/admin/user/delete/{id}")
    public String deleteUser(@PathVariable("id") int id, RedirectAttributes redirectAttributes) {
        userDetailService.deleteUserById(id);
        redirectAttributes.addFlashAttribute("msg", "User deleted successfully!");
        return "redirect:/admin/users/view";
    }
}


