package com.argo_ecom.service;

import java.util.List;
import java.util.Optional;

import javax.management.RuntimeErrorException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.argo_ecom.entity.Category;
import com.argo_ecom.repository.CategoryDao;

@Service
@Transactional
public class CategoryServiceImpl implements CategoryService {

	@Autowired
	private CategoryDao categoryDao; // dependency Injection

	@Override
	public void addCategory(Category category) {
		categoryDao.save(category);

	}

	@Override
	public List<Category> getAllCategories() {

		return categoryDao.findAll();
	}

	@Override
	public Category getCategoryById(int id) {
		Optional<Category> cat = categoryDao.findById(id);
		if (cat.isEmpty())
			throw new RuntimeException("Category is not found for" + id);
		return cat.get();
	}

	@Override
	public Category getCategoryByName(String name) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public void updateCategory(Category category) {
		categoryDao.save(category);

	}

	@Override
	public void deleteCategory(Category category) {
		categoryDao.delete(category);

	}

}
