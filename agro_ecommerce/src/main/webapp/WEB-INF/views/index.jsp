<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>${title }</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath }/css/app_style.css" />
</head>
<body>
	<header>
		<h1>Welcome to Agro E-Commerce</h1>
		<p>Your trusted marketplace for agricultural products</p>
	</header>
	<nav>
		<%@ include file="menu.jsp"%>
	</nav>
	<main>
		<section class="info">
			<h2>Popular Agro Products</h2>
			<p>We offer a wide range of high-quality seeds, fertilizers, and
				farming equipment for every agricultural need.</p>

			<div class="product-grid">
				<div class="product-card">
					<h3>Hybrid Tomato Seeds</h3>
					<img src="${pageContext.request.contextPath}/images/Tomato.jpg"
						width="150" height="200" style="display: block; margin: auto;" />
					<p>High yield, disease resistant.</p>
				</div>
				<div class="product-card">
					<h3>Organic Fertilizer</h3>
					<img
						src="${pageContext.request.contextPath}/images/bio fertilizer.jpg"
						width="150" height="200" style="display: block; margin: auto;" />
					<p>Eco-friendly, soil-enriching formula.</p>
				</div>
				<div class="product-card">
					<h3>Drip Irrigation Kit</h3>
					<img
						src="${pageContext.request.contextPath}/images/drip irrigation.jpg"
						width="150" height="200" style="display: block; margin: auto;" />
					<p>Save water, improve efficiency.</p>
				</div>
				<div class="product-card">
					<h3>Tractor Attachment</h3>
					<img src="${pageContext.request.contextPath}/images/tractor.jpg"
						width="150" height="200" style="display: block; margin: auto;" />
					<p>Fits most models, easy to install.</p>
				</div>
			</div>

		</section>


	</main>
	<aside>
		<h3>Latest News</h3>
		<ul>
			<li>🌾 Monsoon season tips for better crop yield</li>
			<li>👨‍🌾 Upcoming farmer training workshops</li>
			<li>🌱 New subsidies on organic farming tools</li>
		</ul>
	</aside>
	<footer>&copy; 2025 Agro E-Commerce. All rights reserved. </footer>

</body>
</html>