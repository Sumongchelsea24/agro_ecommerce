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
		<h1>Agro E-Commerce Blog</h1>
		<p>Stay informed with the latest trends and tips in agriculture</p>
	</header>

	<nav>
		<%@ include file="menu.jsp" %>
	</nav>

	<main>
		<section class="blog-intro">
			<h2>Latest Blog Posts</h2>
			<form class="search-form" action="searchBlog" method="get">
				<input type="text" name="query" placeholder="Search blog..." />
				<button type="submit">Search</button>
			</form>
		</section>

		<section class="blog-posts">
			<article class="post">
				<h3>5 Sustainable Farming Practices for 2025</h3>
				<p class="meta">By <strong>Dr. Anita Sharma</strong> | May 28, 2025</p>
				<p class="summary">Discover eco-friendly methods that help maintain soil health and crop productivity without harming the environment.</p>
				<a href="blogDetail.jsp?id=1">Read More &raquo;</a>
			</article>

			<article class="post">
				<h3>How to Maximize Profits with Organic Produce</h3>
				<p class="meta">By <strong>Ramesh Gupta</strong> | May 22, 2025</p>
				<p class="summary">Organic farming is booming! Here’s how small-scale farmers can take advantage of the growing demand.</p>
				<a href="blogDetail.jsp?id=2">Read More &raquo;</a>
			</article>

			<article class="post">
				<h3>Using Technology to Forecast Crop Yield</h3>
				<p class="meta">By <strong>Meera Joshi</strong> | May 15, 2025</p>
				<p class="summary">Learn about smart farming tools and data analytics that are transforming how farmers plan and harvest.</p>
				<a href="blogDetail.jsp?id=3">Read More &raquo;</a>
			</article>
		</section>
	</main>

	<aside>
		<h3>Popular Tags</h3>
		<ul class="tags">
			<li><a href="searchBlog?query=organic">#organic</a></li>
			<li><a href="searchBlog?query=technology">#technology</a></li>
			<li><a href="searchBlog?query=training">#training</a></li>
			<li><a href="searchBlog?query=sustainability">#sustainability</a></li>
		</ul>
	</aside>

	<footer>
		<p>&copy; 2025 Agro E-Commerce. All rights reserved.</p>
	</footer>
</body>
</html>
