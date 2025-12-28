<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Agro ${title}</title>
<script src="https://cdn.tailwindcss.com"></script>
<script
	src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.9.1/chart.min.js"></script>
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css"
	rel="stylesheet">
<script>
	tailwind.config = {
		theme : {
			extend : {
				colors : {
					'cordes-blue' : '#1e40af',
					'cordes-dark' : '#1e293b',
					'cordes-light' : '#f8fafc',
					'cordes-accent' : '#3b82f6'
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
						<h1 class="text-2xl font-semibold text-gray-900">Agro Product Dashboard</h1>
						<p class="text-gray-600 text-sm mt-1">Welcome back, here's
							what's happening today</p>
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
			<!-- Stats Cards -->
			<div
				class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
				<div class="bg-white p-6 rounded-xl shadow border border-gray-200">
					<p class="text-sm text-gray-500">Total Farmers</p>
					<p class="text-3xl font-bold text-gray-900">1,200</p>
					<i class="fas fa-tractor text-agro-green text-2xl mt-4"></i>
				</div>
				<div class="bg-white p-6 rounded-xl shadow border border-gray-200">
					<p class="text-sm text-gray-500">Agro Orders</p>
					<p class="text-3xl font-bold text-gray-900">3,450</p>
					<i class="fas fa-seedling text-green-600 text-2xl mt-4"></i>
				</div>
				<div class="bg-white p-6 rounded-xl shadow border border-gray-200">
					<p class="text-sm text-gray-500">Active Products</p>
					<p class="text-3xl font-bold text-gray-900">230</p>
					<i class="fas fa-leaf text-lime-600 text-2xl mt-4"></i>
				</div>
				<div class="bg-white p-6 rounded-xl shadow border border-gray-200">
					<p class="text-sm text-gray-500">Revenue (NPR)</p>
					<p class="text-3xl font-bold text-gray-900">8,40,000</p>
					<i class="fas fa-coins text-yellow-500 text-2xl mt-4"></i>
				</div>
			</div>

			<!-- Stats Cards -->
			<div
				class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
				<div class="bg-white p-6 rounded-xl shadow border border-gray-200">
					<p class="text-sm text-gray-500">Total Farmers</p>
					<p class="text-3xl font-bold text-gray-900">1,200</p>
					<i class="fas fa-tractor text-agro-green text-2xl mt-4"></i>
				</div>
				<div class="bg-white p-6 rounded-xl shadow border border-gray-200">
					<p class="text-sm text-gray-500">Agro Orders</p>
					<p class="text-3xl font-bold text-gray-900">3,450</p>
					<i class="fas fa-seedling text-green-600 text-2xl mt-4"></i>
				</div>
				<div class="bg-white p-6 rounded-xl shadow border border-gray-200">
					<p class="text-sm text-gray-500">Active Products</p>
					<p class="text-3xl font-bold text-gray-900">230</p>
					<i class="fas fa-leaf text-lime-600 text-2xl mt-4"></i>
				</div>
				<div class="bg-white p-6 rounded-xl shadow border border-gray-200">
					<p class="text-sm text-gray-500">Revenue (NPR)</p>
					<p class="text-3xl font-bold text-gray-900">8,40,000</p>
					<i class="fas fa-coins text-yellow-500 text-2xl mt-4"></i>
				</div>
			</div>

			<!-- Chart Section -->
			<div
				class="bg-white rounded-xl shadow border border-gray-200 p-6 mb-8">
				<h2 class="text-xl font-semibold text-gray-800 mb-2">Monthly
					Sales Overview</h2>
				<canvas id="salesChart" class="w-full h-64"></canvas>
			</div>

			<!-- Top Products -->
			<div class="bg-white rounded-xl shadow border border-gray-200 p-6">
				<h2 class="text-xl font-semibold text-gray-800 mb-4">Top Agro
					Products</h2>
				<ul class="divide-y divide-gray-100">
					<li class="py-2 flex justify-between"><span>Tomato
							Seeds</span> <span class="font-semibold">NPR 120</span></li>
					<li class="py-2 flex justify-between"><span>Organic
							Fertilizer</span> <span class="font-semibold">NPR 450</span></li>
					<li class="py-2 flex justify-between"><span>Pesticide
							Pack</span> <span class="font-semibold">NPR 300</span></li>
					<li class="py-2 flex justify-between"><span>Hybrid Corn
							Seeds</span> <span class="font-semibold">NPR 200</span></li>
				</ul>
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
		const ctx = document.getElementById('salesChart').getContext('2d');
		new Chart(ctx, {
			type : 'bar',
			data : {
				labels : [ 'Baisakh', 'Jestha', 'Ashar', 'Shrawan', 'Bhadra',
						'Ashwin' ],
				datasets : [ {
					label : 'Sales (NPR)',
					data : [ 120000, 145000, 110000, 98000, 130000, 160000 ],
					backgroundColor : '#15803d',
					borderRadius : 8
				} ]
			},
			options : {
				responsive : true,
				plugins : {
					legend : {
						display : false
					}
				},
				scales : {
					y : {
						beginAtZero : true,
						ticks : {
							callback : function(value) {
								return 'NPR ' + value.toLocaleString();
							}
						}
					}
				}
			}
		});
	</script>



</body>
</html>