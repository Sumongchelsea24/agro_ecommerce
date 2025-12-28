package com.argo_ecom.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.argo_ecom.entity.Product;
import com.argo_ecom.entity.ProductReview;

public interface ProductReviewDao extends JpaRepository<ProductReview, Integer> {
    
	public List<ProductReview> findByProduct(Product product);
    
   
}

