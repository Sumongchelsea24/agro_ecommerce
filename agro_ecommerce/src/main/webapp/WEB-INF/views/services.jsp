<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>${title}</title>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/app_style.css" />
</head>
<body>
	<header>
		<h1>Our Services</h1>
		<p>Empowering Farmers with Modern Agricultural Solutions</p>
	</header>

	<nav>
		<%@ include file="menu.jsp" %>
	</nav>

	<main>
		<section class="services-overview">
			<h2>What We Offer</h2>
			<p>Agro E-Commerce provides a wide range of services to meet the evolving needs of modern agriculture. From logistics to training, we’ve got you covered.</p>
		</section>

		<section class="services-list">
			<article class="service">
				<h3>📦 Product Marketplace</h3>
				<p>Buy and sell high-quality seeds, fertilizers, tools, and more from verified sellers across the country.</p>
			</article>

			<article class="service">
				<h3>🚚 Logistics & Delivery</h3>
				<p>Doorstep delivery for all agricultural inputs and outputs through our trusted logistics partners.</p>
			</article>

			<article class="service">
				<h3>📊 Market Intelligence</h3>
				<p>Real-time pricing, weather forecasting, and market trends to help you make informed decisions.</p>
			</article>

			<article class="service">
				<h3>🎓 Farmer Training</h3>
				<p>Workshops, webinars, and guides for organic farming, sustainable practices, and modern techniques.</p>
			</article>

			<article class="service">
				<h3>💰 Financial Assistance</h3>
				<p>Assistance with loans, subsidies, insurance, and access to government schemes.</p>
			</article>

			<article class="service">
				<h3>🔧 Equipment Rentals</h3>
				<p>Affordable and accessible rental options for farming equipment and machinery.</p>
			</article>
		</section>
	</main>

	<aside>
		<h3>Why Choose Us?</h3>
		<ul>
			<li>✅ Trusted by 10,000+ farmers</li>
			<li>✅ 24/7 Customer Support</li>
			<li>✅ Transparent Pricing</li>
			<li>✅ Integrated Technology & Service</li>
		</ul>
	</aside>

	<footer>
		<p>&copy; 2025 Agro E-Commerce. All rights reserved.</p>
	</footer>
</body>
</html>
