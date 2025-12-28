<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="cp" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Agro ${title}</title>
<script src="https://cdn.tailwindcss.com"></script>
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css"
	rel="stylesheet">
<script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        'cordes-blue': '#1e40af',
                        'cordes-dark': '#1e293b',
                        'cordes-light': '#f8fafc',
                        'cordes-accent': '#3b82f6'
                    }
                }
            }
        }
    </script>
</head>
<body class="bg-gray-100 min-h-screen">
	<!-- Sidebar -->
	<%@ include file="sidebar.jsp"%>

	<!-- Main Content -->
	<div class="ml-64">
		<!-- Top Header -->
		<header class="bg-white shadow-sm border-b border-gray-200">
			<div class="px-6 py-4">
				<div class="flex items-center justify-between">
					<div>
						<h1 class="text-2xl font-semibold text-gray-900">Admin
							Settings</h1>
						<p class="text-gray-600 text-sm mt-1">Settings</p>
					</div>
					<div class="flex items-center space-x-4">
						<div class="relative">
							<i
								class="fas fa-search absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400"></i>
							<input type="text" placeholder="Search..."
								class="pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-cordes-accent focus:border-transparent outline-none">
						</div>
						<div class="relative">
							<button
								class="p-2 text-gray-600 hover:text-gray-900 hover:bg-gray-100 rounded-lg transition-colors">
								<i class="fas fa-bell text-xl"></i> <span
									class="absolute -top-1 -right-1 w-5 h-5 bg-red-500 text-white text-xs rounded-full flex items-center justify-center">3</span>
							</button>
						</div>
					</div>
				</div>
			</div>
		</header>

		<!-- Main Dashboard Content -->
		<main class="p-6">
			<div class="max-w-2xl mx-auto bg-white p-6 rounded-lg shadow-md">
				<h2 class="text-2xl font-semibold text-gray-800 mb-6">Admin
					Settings</h2>

				<form action="${cp}/admin/settings/updateProfile" method="post"
					class="space-y-4">
					<div>
						<label class="block text-sm font-medium text-gray-600">Username</label>
						<input type="text" name="username" value="${user.username}"
							class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500"
							required>
					</div>

					<div>
						<label class="block text-sm font-medium text-gray-600">Email</label>
						<input type="email" name="email" value="${user.email}"
							class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500"
							required>
					</div>

					<div>
						<label class="block text-sm font-medium text-gray-600">New
							Password</label> <input type="password" name="password"
							class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500">
					</div>

					<div class="flex justify-end">
						<button type="submit"
							class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700">Update
							Profile</button>
					</div>
				</form>

				<div class="mt-6 text-right">
					<a href="${cp}/logout" class="text-red-500 hover:underline"><i
						class="fas fa-sign-out-alt mr-1"></i> Logout</a>
				</div>
			</div>
		</main>

		<footer>
			<div class="px-6 py-4">
				<div class="text-center">
					<p class="text-gray-600 text-sm mt-1">&copy;2025 Agro
						E-Commerce. All rights reserved.</p>
				</div>
			</div>
		</footer>


	</div>

	<script>
       

        // Add some interactive functionality
        document.addEventListener('DOMContentLoaded', function() {
            // Sidebar navigation active state
            const navLinks = document.querySelectorAll('nav a');
            navLinks.forEach(link => {
                link.addEventListener('click', function(e) {
                    e.preventDefault();
                    navLinks.forEach(l => l.classList.remove('bg-gray-700', 'text-white'));
                    navLinks.forEach(l => l.classList.add('text-gray-300'));
                    this.classList.add('bg-gray-700', 'text-white');
                    this.classList.remove('text-gray-300');
                });
            });

            // Set dashboard as active by default
            navLinks[0].classList.add('bg-gray-700', 'text-white');
            navLinks[0].classList.remove('text-gray-300');

            // Notification bell animation
            const bellIcon = document.querySelector('.fa-bell');
            if (bellIcon) {
                setInterval(() => {
                    bellIcon.classList.add('animate-pulse');
                    setTimeout(() => {
                        bellIcon.classList.remove('animate-pulse');
                    }, 1000);
                }, 5000);
            }

          
        });
    </script>
</body>
</html>
