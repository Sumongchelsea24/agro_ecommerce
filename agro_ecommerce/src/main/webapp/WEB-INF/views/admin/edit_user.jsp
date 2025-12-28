<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Edit User</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="p-8 bg-gray-100">

<h2 class="text-xl font-bold mb-4">Edit User</h2>

<form action="${pageContext.request.contextPath}/admin/user/update" method="post" class="space-y-4 bg-white p-6 rounded shadow-md w-1/2">
    <input type="hidden" name="id" value="${user.id}"/>

    <label class="block">
        Name:
        <input type="text" name="firstName" value="${user.firstName}" class="w-full border p-2 rounded"/>
    </label>

    <label class="block">
        Email:
        <input type="email" name="email" value="${user.email}" class="w-full border p-2 rounded"/>
    </label>

    <label class="block">
        Phone:
        <input type="text" name="phoneNo" value="${user.phoneNo}" class="w-full border p-2 rounded"/>
    </label>

    <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700">Update</button>
    <a href="${pageContext.request.contextPath}/admin/users/view" class="ml-4 text-gray-600">Cancel</a>
</form>

</body>
</html>
