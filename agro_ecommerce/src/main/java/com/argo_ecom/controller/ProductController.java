package com.argo_ecom.controller;

import java.security.Principal;
import java.time.LocalDateTime;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.argo_ecom.entity.Product;
import com.argo_ecom.entity.ProductReview;
import com.argo_ecom.entity.UserDetail;
import com.argo_ecom.repository.ProductReviewDao;
import com.argo_ecom.service.CategoryService;
import com.argo_ecom.service.ProductService;
import com.argo_ecom.service.UploadService;
import com.argo_ecom.service.UserDetailService;

@Controller
public class ProductController {

	private final CategoryController categoryController;

	@Autowired
	private CategoryService categoryService;

	@Autowired
	private UploadService uploadService;

	@Autowired
	private ProductService productService;

	@Autowired
	private UserDetailService userDetailService;

	@Autowired
	private ProductReviewDao productReviewDao;

	ProductController(CategoryController categoryController) {
		this.categoryController = categoryController;
	}

	@GetMapping("/admin/product/add")
	public String addProduct(Model m, Principal p) {
		addEssentials(m, p);
		m.addAttribute("category_list", categoryService.getAllCategories());
		return "admin/product";
	}

	@PostMapping("/admin/product/save")
	public String saveProduct(@ModelAttribute Product product) {
		// System.out.println("Product name: "+ product.getName());
		product.setImageName(product.getImage().getOriginalFilename());

		// upload Product Image
		if (!uploadService.uploadProductImage(product.getImage())) {
			return "redirect:/admin/product/add?image_upload_failed=true";
		}
		// image uploaded, now save product detail in the database
		Product p = productService.saveProduct(product);
		System.out.println("Product Saved: " + p.getId());

		return "redirect:/admin/product/show#product_table";
	}

	@GetMapping("/admin/product/show")
	public String showProduct(Model m, Principal p) {
		addEssentials(m, p);
		m.addAttribute("category_list", categoryService.getAllCategories());
		m.addAttribute("product_list", productService.getAllProducts());

		return "admin/product";
	}

	@GetMapping("/admin/product/edit/{id}")
	public String editProduct(@PathVariable("id") int id, Model model, Principal principal) {
		addEssentials(model, principal);

		Product product = productService.getProductById(id);
		if (product == null) {
			return "redirect:/admin/product/show?not_found=true";
		}

		model.addAttribute("category_list", categoryService.getAllCategories());
		model.addAttribute("product", product);
		return "admin/product_edit"; // separate edit view or reuse 'admin/product' with conditional logic
	}

	@PostMapping("/admin/product/update")
	public String updateProduct(@ModelAttribute Product product) {
		Product existing = productService.getProductById(product.getId());

		if (product.getImage() != null && !product.getImage().isEmpty()) {
			product.setImageName(product.getImage().getOriginalFilename());

			if (!uploadService.uploadProductImage(product.getImage())) {
				return "redirect:/admin/product/edit/" + product.getId() + "?image_upload_failed=true";
			}
		} else {
			product.setImageName(existing.getImageName()); // preserve existing image if not changed
		}

		productService.saveProduct(product);
		return "redirect:/admin/product/show#product_table";
	}

	@GetMapping("/admin/product/delete/{id}")
	public String deleteProduct(@PathVariable("id") int id) {
		productService.deleteProductById(id);
		return "redirect:/admin/product/show?deleted=true";
	}

	public void addEssentials(Model model, Principal principal) {
		model.addAttribute("title", "Product");
		model.addAttribute("username", principal.getName());
	}
	
	@PostMapping("/user/product/{productId}/review")
	public String submitReview(@PathVariable int productId, @RequestParam int rating, @RequestParam String comment,
			Principal principal, Model model) {

		Product product = productService.getProductById(productId);
		UserDetail user = userDetailService.getUserByUsername(principal.getName());

		ProductReview review = new ProductReview();
		review.setProduct(product);
		review.setUser(user);
		review.setRating(rating);
		review.setComment(comment);
		review.setReviewDate(LocalDateTime.now());

		productReviewDao.save(review);

		// Fetch updated product with reviews again
		Product updatedProduct = productService.getProductById(productId);
		model.addAttribute("product", updatedProduct);

		return "redirect:/user/product/" + productId; // Not redirect
	}



}
