package com.argo_ecom.service;

import java.util.List;

import com.argo_ecom.entity.Product;
import com.argo_ecom.entity.ProductReview;

public interface ProductReviewService {
	 ProductReview saveReview(ProductReview review);

	    List<ProductReview> getReviewsByProduct(Product product);

	    double getAverageRating(Product product); // Optional: for showing star rating average

}
