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
		<h1>Contact Us</h1>
		<p>We’re here to help you grow</p>
	</header>

	<nav>
		<%@ include file="menu.jsp" %>
	</nav>

	<main>
		<section class="contact-intro">
			<h2>Get in Touch</h2>
			<p>If you have questions about our products, services, or need farming advice, feel free to contact us using the form below or reach out via email/phone.</p>
		</section>

		<section class="contact-form-section">
			<form action="submitContactForm" method="post" class="contact-form">
				<label for="name">Name:</label>
				<input type="text" id="name" name="name" required placeholder="Your full name">

				<label for="email">Email:</label>
				<input type="email" id="email" name="email" required placeholder="example@domain.com">

				<label for="subject">Subject:</label>
				<input type="text" id="subject" name="subject" required placeholder="Inquiry Subject">

				<label for="message">Message:</label>
				<textarea id="message" name="message" rows="5" required placeholder="Type your message here..."></textarea>

				<button type="submit">Send Message</button>
			</form>
		</section>

		<section class="contact-details">
			<h3>Contact Information</h3>
			<p><strong>📍 Address:</strong> Agro E-Commerce Pvt. Ltd., Tarakeshwor-8, Jarankhu, Kathmandu,Nepal</p>
			<p><strong>📞 Phone:</strong> 9846204360</p>
			<p><strong>📧 Email:</strong> support@agroecommerce.in</p>
		</section>

		<!-- Optional: Embed map -->
		<section class="contact-map">
			<h3>Find Us on the Map</h3>
			<iframe src="https://www.google.com/maps/embed?..." width="100%" height="300" style="border:0;" allowfullscreen></iframe>
		</section>
	</main>

	<aside>
		<h3>Latest News</h3>
		<ul>
			<li>✅ Monsoon season tips for better crop yield</li>
			<li>✅ Upcoming farmer training workshops</li>
			<li>✅ New subsidies on organic farming tools</li>
		</ul>
	</aside>

	<footer>
		<p>&copy; 2025 Agro E-Commerce. All rights reserved.</p>
	</footer>
</body>
</html>
