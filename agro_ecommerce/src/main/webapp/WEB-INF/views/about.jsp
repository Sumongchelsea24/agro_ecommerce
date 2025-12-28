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
		<h1>About Agro E-Commerce</h1>
		<p>Your trusted partner in agricultural innovation and sustainability</p>
	</header>

	<nav>
		<%@ include file="menu.jsp" %>
	</nav>

	<main>
		<section class="about-intro">
			<h2>Who We Are</h2>
			<p>Agro E-Commerce is a digital marketplace dedicated to transforming agriculture through technology, transparency, and accessibility. We connect farmers, suppliers, and buyers to create a seamless agricultural ecosystem across India.</p>
		</section>

		<section class="about-values">
			<div class="value-block">
				<h3>🌱 Our Mission</h3>
				<p>To empower farmers with fair access to high-quality products, real-time market data, and sustainable practices that ensure long-term growth and food security.</p>
			</div>

			<div class="value-block">
				<h3>🚜 Our Vision</h3>
				<p>To become India’s leading agri-tech platform, revolutionizing the supply chain and enabling every farmer to thrive in the digital economy.</p>
			</div>
		</section>

		<section class="about-history">
			<h2>Our Journey</h2>
			<p>Founded in 2022, Agro E-Commerce started as a small startup with a big dream. In just a few years, we have onboarded thousands of farmers, launched nationwide logistics, and built a team of experts passionate about agriculture and innovation.</p>
		</section>

		<section class="about-team">
			<h2>Meet the Team</h2>
			<div class="team-members">
				<article class="team-member">
					<img src="${pageContext.request.contextPath}/images/founder.jpg" alt="Founder Photo">
					<h4>Anil Verma</h4>
					<p>Founder & CEO – Visionary leader with a passion for sustainable farming and digital transformation.</p>
				</article>

				<article class="team-member">
					<img src="${pageContext.request.contextPath}/images/tech_head.jpg" alt="CTO Photo">
					<h4>Priya Singh</h4>
					<p>CTO – Leads our product and technology initiatives with experience in building scalable agri-tech platforms.</p>
				</article>

				<!-- Add more team members as needed -->
			</div>
		</section>
	</main>

	<aside>
		<h3>Quick Facts</h3>
		<ul>
			<li>✅ 50,000+ happy farmers</li>
			<li>✅ 150+ verified suppliers</li>
			<li>✅ Operations in 20+ states</li>
			<li>✅ ISO 9001:2015 certified</li>
		</ul>
	</aside>

	<footer>
		<p>&copy; 2025 Agro E-Commerce. All rights reserved.</p>
	</footer>
</body>
</html>
