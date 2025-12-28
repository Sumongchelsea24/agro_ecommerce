package com.argo_ecom.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.argo_ecom.entity.OrderDetail;
import com.argo_ecom.entity.UserDetail;
import com.argo_ecom.repository.OrderDetailDao;

@Service
@Transactional
public class OrderDetailServiceImpl implements OrderDetailService {

	@Autowired
	private OrderDetailDao orderDetailDao;

	@Override
	public void saveOrder(OrderDetail orderDetail) {

		orderDetailDao.save(orderDetail);
	}

	@Override
	public List<OrderDetail> getAllOrders() {

		return orderDetailDao.findAll();
	}

	@Override
	public List<OrderDetail> getUsersOrders(UserDetail userDetail) {

		return orderDetailDao.findByUserDetail(userDetail);
	}

	@Override
	public List<OrderDetail> getOrdersByStatus(String status) {

		return orderDetailDao.findByStatus(status);
	}

	@Override
	public List<OrderDetail> getOrdersByPaymentMode(String paymentMode) {

		return orderDetailDao.findByPaymentMode(paymentMode);
	}

	@Override
	public OrderDetail getOrderById(int id) {

		return orderDetailDao.findById(id).get();
	}

	@Override
	public void updateOrder(OrderDetail orderDetail) {
		orderDetailDao.save(orderDetail);

	}

	@Override
	public void deleteOrder(OrderDetail orderDetail) {
		orderDetailDao.delete(orderDetail);
	}

}
