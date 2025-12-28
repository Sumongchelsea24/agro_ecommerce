package com.argo_ecom.controller;

import java.security.Principal;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.argo_ecom.entity.Category;
import com.argo_ecom.service.CategoryService;

@Controller
public class CategoryController {
	// Alternative to Autowired

	private CategoryService categoryService;

	public CategoryController(CategoryService categoryService) {
		this.categoryService = categoryService;
	}

	public void addEssentials(Model model, Principal principal) {
		model.addAttribute("title", "Category");
		model.addAttribute("username", principal.getName());
	}

	@GetMapping("/admin/category/add")
	public String addCategory(Model m, Principal p) {
		addEssentials(m, p);
		m.addAttribute("category_list", categoryService.getAllCategories());
		return "admin/category";

	}

	@PostMapping("/admin/category/save")
	public String saveCategory(
	        @RequestParam("name") String name,
	        @RequestParam("description") String description,
	        @RequestParam("categoryParent") int parentCategory,
	        Model model,
	        Principal principal) {

	    Category category = new Category();
	    category.setName(name);
	    category.setDescription(description);
	    category.setCategoryParent(parentCategory);

	    categoryService.addCategory(category);

	    return "redirect:/admin/category/add";
	}


	@GetMapping("/admin/category/show")
	public String showCategory(Model m, Principal p) {
		addEssentials(m, p);
		m.addAttribute("category_list", categoryService.getAllCategories());
		return "admin/category";

	}

	@GetMapping("/admin/category/edit/{id}")
	public String editCategory(@PathVariable("id") int cid, Model m, Principal p) {
		addEssentials(m, p);
		m.addAttribute("edit", true);
		m.addAttribute("edit_category", categoryService.getCategoryById(cid));
		m.addAttribute("category_list", categoryService.getAllCategories());
		return "admin/category";

	}

	@PostMapping("/admin/category/update")
	public String updateCategory(
	        @RequestParam("id") int id,
	        @RequestParam("name") String name,
	        @RequestParam("description") String description,
	        @RequestParam("categoryParent") int parentCategory,
	        Model model,
	        Principal principal) {

	    Category category = categoryService.getCategoryById(id);
	    category.setName(name);
	    category.setDescription(description);
	    category.setCategoryParent(parentCategory);

	    categoryService.updateCategory(category);

	    return "redirect:/admin/category/add";
	}


	@GetMapping("/admin/category/delete/{id}")
	public String deleteCategory(@PathVariable("id") int cid) {

		// Category deleteCategory = categoryService.getCategoryById(cid); // deleting
		// persistent object

		Category deleteCategory = new Category(); // deleting transient object
		deleteCategory.setId(cid);

		categoryService.deleteCategory(deleteCategory);
		return "redirect:/admin/category/show#category_table";
	}

}
