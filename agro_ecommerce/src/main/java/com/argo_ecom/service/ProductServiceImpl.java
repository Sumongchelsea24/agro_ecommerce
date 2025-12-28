package com.argo_ecom.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.argo_ecom.entity.Category;
import com.argo_ecom.entity.Product;
import com.argo_ecom.repository.ProductDao;

@Service
@Transactional
public class ProductServiceImpl implements ProductService {

	@Autowired
	private ProductDao productDao;
	
	

	@Override
	public Product saveProduct(Product product) {

		return productDao.save(product);
	}
	
	@Override
	public Product getProductById() {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public List<Product> getAllProducts() {

		return productDao.findAll();
	}

	@Override
	public List<Product> getProductsByName(String name) {

		return productDao.findByNameLike(name);
	}

	@Override
	public List<Product> getProductsByCategory(Category category) {

		return productDao.findByCategory(category);
	}

	@Override
	public List<Product> getLessAvailableProducts(int quantity) {

		return productDao.findByAvailableStockLessThan(quantity);
	}

	@Override
	public List<Product> getProductsByNameAndFarm(String name, String farm) {

		return productDao.findByNameAndFarmName(name, farm);
	}

	@Override
	public Product updateProduct(Product product) {

		return productDao.save(product);
	}

	@Override
	public void deleteProduct(Product product) {
		productDao.delete(product);

	}

	@Override
	public void deleteProducts(List<Product> products) {
		productDao.deleteAll(products);

	}

	@Override
	public Product getProductById(int id) {
		
		return productDao.findById(id).orElse(null);
	}

	@Override
	public void deleteProductById(int id) {
		 productDao.deleteById(id);
	}


		
	}


