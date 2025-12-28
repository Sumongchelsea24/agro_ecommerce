<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="cp" value="${pageContext.request.contextPath }" />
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
<link rel="stylesheet"
	href="https://cdn.datatables.net/1.10.25/css/jquery.dataTables.min.css">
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
						<h1 class="text-2xl font-semibold text-gray-900">Manage
							Orders</h1>
						<p class="text-gray-600 text-sm mt-1">Order Processing..</p>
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

			<section>
				<div class="container mx-auto px-4 sm:px-6 lg:px-8 py-8">
					<h2 class="text-2xl font-bold mb-4">Displaying All Orders</h2>
					<table id="category_table" class="table-auto w-full">
						<thead>
							<tr>
								<th class="px-4 py-2">Order ID</th>
								<th class="px-4 py-2">Date</th>
								<th class="px-4 py-2">Amount</th>
								<th class="px-4 py-2">Status</th>
								<th class="px-4 py-2">Edit</th>
								<th class="px-4 py-2">View Detail</th>
							</tr>
						</thead>
						<tbody>

							<c:forEach items="${order_list}" var="order">
								<tr>
									<td class="border px-4 py-2">${order.id }</td>
									<td class="border px-4 py-2">${order.orderDate }</td>
									<td class="border px-4 py-2">${order.billAmount}</td>
									<td class="border px-4 py-2">
										<form action="${cp}/admin/order/update/${order.id}"
											method="get">
											<select name="status" required>
												<option value="PENDING"
													${order.status eq 'PENDING'? 'selected':'' }>
													Pending</option>
												<option value="PROCESSING"
													${order.status eq 'PROCESSING'? 'selected':'' }>
													Processing</option>
												<option value="IN_DELIVERY"
													${order.status eq 'IN_DELIVERY'? 'selected':'' }>
													In Delivery</option>
												<option value="COMPLETED"
													${order.status eq 'COMPLETED'? 'selected':'' }>
													Completed</option>
												<option value="CANCELLED"
													${order.status eq 'CANCELLED'? 'selected':'' }>
													Cancelled</option>
											</select>
									</td>
									<td class="border px-4 py-2">
										<button type="submit"
											class="flex items-center justify-center w-10 h-10 bg-orange-400 text-white transition-transform hover:scale-110">
											<i class="fas fa-edit"></i>
										</button>
									</td>
									</form>
									<td class="border px-4 py-2">
										<button onclick="openUserModal(${order.userDetail.id})"
											class="flex items-center justify-center w-10 h-10 bg-red-900 text-white transition-transform hover:scale-110">
											<i class="fas fa-eye"></i>
										</button>
									</td>

								</tr>
							</c:forEach>

						</tbody>
					</table>
				</div>


			</section>

		</main>

		<footer>
			<div class="px-6 py-4">
				<div class="text-center">
					<p class="text-gray-600 text-sm mt-1">&copy;2025 Agro
						E-Commerce. All rights reserved.</p>
				</div>
			</div>
		</footer>
		<!-- User Detail Modal -->
		<div id="userModal"
			class="fixed inset-0 bg-black bg-opacity-50 hidden justify-center items-center z-50">
			<div class="bg-white p-6 rounded-lg shadow-lg w-96 relative">
				<button onclick="closeUserModal()"
					class="absolute top-2 right-2 text-gray-500 hover:text-black">✖</button>
				<h2 class="text-xl font-semibold mb-4">User Details</h2>
				<div id="userDetailContent" class="text-gray-800 space-y-2">
					<p class="text-center text-gray-500">Loading...</p>
				</div>
			</div>
		</div>

		<script>
document.addEventListener('DOMContentLoaded', function () {
    // Highlight active link based on current URL
    const currentPath = window.location.pathname;
    const navLinks = document.querySelectorAll('.sidebar a, nav a');

    navLinks.forEach(link => {
        const linkPath = new URL(link.href).pathname;
        if (linkPath === currentPath) {
            link.classList.add('bg-gray-700', 'text-white');
            link.classList.remove('text-gray-300');
        } else {
            link.classList.remove('bg-gray-700', 'text-white');
            link.classList.add('text-gray-300');
        }
    });

    // Bell animation (optional)
    const bellIcon = document.querySelector('.fa-bell');
    if (bellIcon) {
        setInterval(() => {
            bellIcon.classList.add('animate-pulse');
            setTimeout(() => bellIcon.classList.remove('animate-pulse'), 1000);
        }, 5000);
    }
});
</script>

		<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
		<script
			src="https://cdn.datatables.net/1.10.25/js/jquery.dataTables.min.js"></script>

		<script>
    $(document).ready(function() {
        $('#category_table').DataTable({
            // Add any customization options here
        });
    });
</script>
		<script>
function openUserModal(userId) {
    fetch('${cp}/admin/user/detail/' + userId)
        .then(response => response.text())
        .then(data => {
            document.getElementById('userDetailContent').innerHTML = data;
            const modal = document.getElementById('userModal');
            modal.classList.remove('hidden');
            modal.classList.add('flex');
        })
        .catch(() => {
            document.getElementById('userDetailContent').innerHTML = '<p class="text-red-500">Error loading user details.</p>';
        });
}

function closeUserModal() {
    const modal = document.getElementById('userModal');
    modal.classList.add('hidden');
    modal.classList.remove('flex');
}
</script>
</body>
</html>