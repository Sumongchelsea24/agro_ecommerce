package com.argo_ecom.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.argo_ecom.entity.Category;

@Repository
public interface CategoryDao extends JpaRepository<Category, Integer> {
	
	//basic implementation  generated save, findAll, findById, update and delete
	// we can add specific method that will also generated
	
	public Category findByName(String name);

}
