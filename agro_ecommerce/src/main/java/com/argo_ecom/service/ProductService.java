package com.argo_ecom.service;

import java.util.List;

import com.argo_ecom.entity.Category;
import com.argo_ecom.entity.Product;

public interface ProductService {
	
	public Product saveProduct(Product product);
	
	public Product getProductById();
	
	public List<Product> getAllProducts();
	
	public List<Product> getProductsByName(String name);
	
	public List<Product> getProductsByCategory(Category category);
	
	public List<Product> getLessAvailableProducts(int quantity);
	
	public List<Product> getProductsByNameAndFarm(String name,String farm);
	
	public Product updateProduct(Product product);
	
	public void deleteProduct(Product product);
	
	public void deleteProducts(List<Product> products);
	
	// ✅ Add these for edit/delete controller handlers
    Product getProductById(int id);

    void deleteProductById(int id);

}
