<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<p>
		<strong>Full Name:</strong> ${user.firstName} ${user.lastName}
	</p>
	<p>
		<strong>Email:</strong> ${user.email}
	</p>
	<p>
		<strong>Phone:</strong> ${user.phoneNo}
	</p>
	<p>
		<strong>Address:</strong> ${user.address}
	</p>
	<p>
		<strong>Username:</strong> ${user.username}
	</p>
	<p>
		<strong>Role:</strong> ${user.authority}
	</p>
	<!-- This is transient, used maybe during registration -->



</body>
</html>