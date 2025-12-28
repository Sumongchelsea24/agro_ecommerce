package com.argo_ecom.service;

import java.util.List;

import com.argo_ecom.entity.UserDetail;

public interface UserDetailService {

	public UserDetail saveUser(UserDetail userDetail);

	public List<UserDetail> getAllUsers();

	public UserDetail getUserById(int id);

	public UserDetail getUserByUsername(String username);

	public void deleteUserById(int id);

	public void updateUser(UserDetail user);

	public void deleteUser(UserDetail deleteUser);
}
