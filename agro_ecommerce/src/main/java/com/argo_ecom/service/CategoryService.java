package com.argo_ecom.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.argo_ecom.entity.Category;

@Service
public interface CategoryService {
  
	public void addCategory (Category category);
	
	public List<Category> getAllCategories();
	
	public Category getCategoryById(int id);
	
	public Category getCategoryByName(String name);
	
	public void updateCategory (Category category);
	
	public void deleteCategory (Category category);
}
