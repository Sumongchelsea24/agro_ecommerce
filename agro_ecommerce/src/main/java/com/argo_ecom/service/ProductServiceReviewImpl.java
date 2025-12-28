package com.argo_ecom.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.argo_ecom.entity.Product;
import com.argo_ecom.entity.ProductReview;
import com.argo_ecom.repository.ProductReviewDao;

@Service
public class ProductServiceReviewImpl implements ProductReviewService {

    @Autowired
    private ProductReviewDao productReviewDao;

    @Override
    public ProductReview saveReview(ProductReview review) {
        return productReviewDao.save(review);
    }

    @Override
    public List<ProductReview> getReviewsByProduct(Product product) {
        return productReviewDao.findByProduct(product);
    }

    @Override
    public double getAverageRating(Product product) {
        List<ProductReview> reviews = productReviewDao.findByProduct(product);
        if (reviews.isEmpty()) return 0.0;

        double sum = reviews.stream().mapToInt(ProductReview::getRating).sum();
        return sum / reviews.size();
    }

}
