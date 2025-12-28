package com.argo_ecom.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.argo_ecom.entity.UserDetail;
import com.argo_ecom.repository.UserDetailDao;

@Service
@Transactional
public class UserDetailServiceImpl implements UserDetailService {

	@Autowired
	private UserDetailDao userDetailDao;

	@Override
	public UserDetail saveUser(UserDetail userDetail) {
		return userDetailDao.save(userDetail);
	}

	@Override
	public List<UserDetail> getAllUsers() {

		return userDetailDao.findAll();
	}

	@Override
	public UserDetail getUserById(int id) {

		return userDetailDao.findById(id).get();
	}

	@Override
	public UserDetail getUserByUsername(String username) {

		return userDetailDao.findByUsername(username);
	}

	@Override
	public void deleteUserById(int id) {
		userDetailDao.deleteById(id);

	}

	@Override
	public void updateUser(UserDetail user) {

		userDetailDao.save(user);
	}

	@Override
	public void deleteUser(UserDetail deleteUser) {
		userDetailDao.delete(deleteUser);
		
	}

}
