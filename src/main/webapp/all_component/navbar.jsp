<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@page isELIgnored="false"%>

<div class="container-fluid"
	style="height: 10px; background-color: #303f9f"></div>

<div class="container-fluid p-3 bg-light">
	<div class="row align-items-center">
		<div class="col-md-3 text-success">
			<h3 class="fw-bold">
				<i class="fa-solid fa-book-shield"></i> BookStore <small
					class="text-muted" style="font-size: 14px;"></small>
			</h3>
		</div>

		<div class="col-md-5">
			<form class="d-flex my-2 my-lg-0" action="search.jsp" method="get">
				<input class="form-control me-2" type="search" name="ch"
					placeholder="Book Name (or) Author Name" aria-label="Search">
				<button class="btn btn-primary" type="submit">
					<i class="fa-solid fa-magnifying-glass"></i> Search
				</button>
			</form>
		</div>

		<c:if test="${not empty userobj}">
			<div class="col-md-4 text-end">
				<a href="checkout.jsp"
					class="text-decoration-none me-3 position-relative"> <i
					class="fa-solid fa-cart-shopping fa-2x text-dark"></i>
				</a> <a href="setting.jsp" class="btn btn-success ms-2"> <i
					class="fa-solid fa-user-circle"></i> ${userobj.name}
				</a> <a href="logout" class="btn btn-primary ms-2"> <i
					class="fa-solid fa-right-from-bracket"></i> Logout
				</a>
			</div>
		</c:if>

		<c:if test="${empty userobj}">
			<div class="col-md-4 text-end">
				<a href="login.jsp" class="btn btn-success"> <i
					class="fa-solid fa-right-to-bracket"></i> Login
				</a> <a href="register.jsp" class="btn btn-primary ms-2"> <i
					class="fa-solid fa-user-plus"></i> Register
				</a>
			</div>
		</c:if>
	</div>
</div>

<nav
	class="navbar navbar-expand-lg navbar-dark bg-custom sticky-top shadow-sm">
	<div class="container-fluid">
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>

		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav me-auto mb-2 mb-lg-0">
				<li class="nav-item"><a class="nav-link active"
					href="index.jsp"><i class="fa-solid fa-house-chimney"></i> Home</a>
				</li>
				<li class="nav-item"><a class="nav-link"
					href="all_recent_book.jsp"><i
						class="fa-solid fa-clock-rotate-left"></i> Recent Books</a></li>
				<li class="nav-item"><a class="nav-link"
					href="all_new_book.jsp"><i class="fa-solid fa-plus-square"></i>
						New Books</a></li>
				<li class="nav-item"><a class="nav-link"
					href="all_old_book.jsp"><i class="fa-solid fa-box-archive"></i>
						Old Books</a></li>
			</ul>

			<div class="d-flex">
				<a href="setting.jsp" class="btn btn-light btn-sm me-2"> <i
					class="fa-solid fa-gears"></i> Setting
				</a> <a href="contact.jsp" class="btn btn-light btn-sm"> <i
					class="fa-solid fa-envelope"></i> Contact Us
				</a>
			</div>
		</div>
	</div>
</nav>