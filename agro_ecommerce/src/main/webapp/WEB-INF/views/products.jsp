<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="cp" value="${pageContext.request.contextPath }"></c:set>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>${title}</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/app_style.css" />
<script src="https://cdn.tailwindcss.com"></script>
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
<body>
	<header>
		<h1>Our Products</h1>
		<p>Quality agricultural products sourced from trusted suppliers</p>
	</header>

	<nav>
		<%@ include file="menu.jsp"%>
	</nav>

	<main>
		<section class="product-intro">
			<h2>Browse Our Product Categories</h2>
			<p>Find high-quality seeds, tools, fertilizers, and more to
				support your farming journey.</p>
		</section>
		<section class="container mx-auto p-10 md:py-12 px-0 md:p-8 md:px-0">
			<section
				class="p-5 md:p-0 grid grid-cols-1 sm:grid-cols-1 md:grid-cols-2 xl:grid-cols-3 2xl:grid-cols-4 gap-10 items-start ">

				<c:forEach items="${product_list }" var="product">
					<section
						class="p-5 py-10 bg-purple-50 text-center transform duration-500 hover:-translate-y-2 cursor-pointer">
						<img src="${cp }/product_image/${product.imageName}"
							alt="${product.imageName}">
						<div class="space-x-1 flex justify-center mt-10">
							<svg class="w-4 h-4 mx-px fill-current text-orange-600"
								xmlns="http://www.w3.org/2000/svg" viewBox="0 0 14 14">
                    <path
									d="M6.43 12l-2.36 1.64a1 1 0 0 1-1.53-1.11l.83-2.75a1 1 0 0 0-.35-1.09L.73 6.96a1 1 0 0 1 .59-1.8l2.87-.06a1 1 0 0 0 .92-.67l.95-2.71a1 1 0 0 1 1.88 0l.95 2.71c.13.4.5.66.92.67l2.87.06a1 1 0 0 1 .59 1.8l-2.3 1.73a1 1 0 0 0-.34 1.09l.83 2.75a1 1 0 0 1-1.53 1.1L7.57 12a1 1 0 0 0-1.14 0z">
                    </path>
                </svg>
							<svg class="w-4 h-4 mx-px fill-current text-orange-600"
								xmlns="http://www.w3.org/2000/svg" viewBox="0 0 14 14">
                    <path
									d="M6.43 12l-2.36 1.64a1 1 0 0 1-1.53-1.11l.83-2.75a1 1 0 0 0-.35-1.09L.73 6.96a1 1 0 0 1 .59-1.8l2.87-.06a1 1 0 0 0 .92-.67l.95-2.71a1 1 0 0 1 1.88 0l.95 2.71c.13.4.5.66.92.67l2.87.06a1 1 0 0 1 .59 1.8l-2.3 1.73a1 1 0 0 0-.34 1.09l.83 2.75a1 1 0 0 1-1.53 1.1L7.57 12a1 1 0 0 0-1.14 0z">
                    </path>
                </svg>
							<svg class="w-4 h-4 mx-px fill-current text-orange-600"
								xmlns="http://www.w3.org/2000/svg" viewBox="0 0 14 14">
                    <path
									d="M6.43 12l-2.36 1.64a1 1 0 0 1-1.53-1.11l.83-2.75a1 1 0 0 0-.35-1.09L.73 6.96a1 1 0 0 1 .59-1.8l2.87-.06a1 1 0 0 0 .92-.67l.95-2.71a1 1 0 0 1 1.88 0l.95 2.71c.13.4.5.66.92.67l2.87.06a1 1 0 0 1 .59 1.8l-2.3 1.73a1 1 0 0 0-.34 1.09l.83 2.75a1 1 0 0 1-1.53 1.1L7.57 12a1 1 0 0 0-1.14 0z">
                    </path>
                </svg>
							<svg class="w-4 h-4 mx-px fill-current text-orange-600"
								xmlns="http://www.w3.org/2000/svg" viewBox="0 0 14 14">
                    <path
									d="M6.43 12l-2.36 1.64a1 1 0 0 1-1.53-1.11l.83-2.75a1 1 0 0 0-.35-1.09L.73 6.96a1 1 0 0 1 .59-1.8l2.87-.06a1 1 0 0 0 .92-.67l.95-2.71a1 1 0 0 1 1.88 0l.95 2.71c.13.4.5.66.92.67l2.87.06a1 1 0 0 1 .59 1.8l-2.3 1.73a1 1 0 0 0-.34 1.09l.83 2.75a1 1 0 0 1-1.53 1.1L7.57 12a1 1 0 0 0-1.14 0z">
                    </path>
                </svg>
							<svg class="w-4 h-4 mx-px fill-current text-gray-300"
								xmlns="http://www.w3.org/2000/svg" viewBox="0 0 14 14">
                    <path
									d="M6.43 12l-2.36 1.64a1 1 0 0 1-1.53-1.11l.83-2.75a1 1 0 0 0-.35-1.09L.73 6.96a1 1 0 0 1 .59-1.8l2.87-.06a1 1 0 0 0 .92-.67l.95-2.71a1 1 0 0 1 1.88 0l.95 2.71c.13.4.5.66.92.67l2.87.06a1 1 0 0 1 .59 1.8l-2.3 1.73a1 1 0 0 0-.34 1.09l.83 2.75a1 1 0 0 1-1.53 1.1L7.57 12a1 1 0 0 0-1.14 0z">
                    </path>
                </svg>
						</div>
						<h1 class="text-3xl my-5">${product.name}</h1>
						<p class="mb-5">${product.description}</p>
						<h2 class="font-semibold mb-5">Price: ${product.perUnitPrice }</h2>
						<h2 class="font-semibold mb-5">Discounted Price:
							${product.discount ne 0 ? product.perUnitPrice - (product.perUnitPrice * product.discount/100): product.perUnitPrice }
						</h2>
						<h2 class="font-semibold mb-5">Available Stock:
							${product.availableStock eq 0 ? "Out Of Stock" : product.availableStock }
						</h2>
						<form action="${cp }/user/cart/add/${product.id}?">
							<input type="hidden" name="${_csrf.parameterName }"
								value="${_csrf.token }" /> <label>Quantity</label> <input
								class="mb-5" type="number" min="1" step="1" name="quantity"
								value="1" required="required" />
							<button type="submit"
								class="p-2 px-6 bg-purple-500 text-white rounded-md hover:bg-purple-600">Add
								to Cart</button>
						</form>
						
					</section>
				</c:forEach>

			</section>
		</section>
	</main>

	<aside>
		<h3>Why Shop With Us?</h3>
		<ul>
			<li>✅ Government-certified suppliers</li>
			<li>✅ Competitive prices and bulk discounts</li>
			<li>✅ Doorstep delivery</li>
			<li>✅ 24/7 support for order tracking and queries</li>
		</ul>
	</aside>

	<footer>
		<p>&copy; 2025 Agro E-Commerce. All rights reserved.</p>
	</footer>
</body>
</html>
