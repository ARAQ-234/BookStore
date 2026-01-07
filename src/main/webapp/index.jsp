<%@page import="entity.User"%>
<%@page import="entity.BookDtls"%>
<%@page import="DAO.BookDAOImpl"%>
<%@page import="DB.DBConnection"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Store</title>
<c:import url="all_component/allCss.jsp" />
<style>
/* Carousel container */
#carouselExampleFade {
	overflow: hidden;
}

/* Fade transition */
.carousel-fade .carousel-item {
	transition: opacity 1.2s ease-in-out;
}

.carousel-caption {
	position: absolute;
	top: 2%; 
	text-align: center;
}

.carousel-item img {
	width: 100%;
	height: 500px;
	object-fit: cover;
	display: block;
}


.carousel-fade .carousel-item {
	transition: opacity 1.5s ease-in-out;

}


.carousel-item img {
	transition: transform 0.5s ease;
}

.carousel-caption h2 {
	font-size: 3rem;
	font-weight: 900;
	color: #ffffff;
	text-shadow: 3px 3px 10px rgba(0, 0, 0, 0.8);
	letter-spacing: 1px;
}

.crd-ho:hover {
	background-color: #fcf7f7;
}
</style>

</head>
<body
	style="background-color: #f7f7f7; display: flex; flex-direction: column; min-height: 100vh; margin: 0;">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
$(document).ready(function() {
    $('.add-cart-btn').click(function(e) {
        e.preventDefault(); 
        
        var href = $(this).attr('href'); 

        $.ajax({
            url: href,
            type: 'GET',
            success: function(response) {
                alert("Book added to cart successfully!");
            },
            error: function() {
                alert("Something went wrong!");
            }
        });
    });
});
</script>
	<%
	
	User u = (User) session.getAttribute("userobj");
	%>

	<c:import url="all_component/navbar.jsp" />
	<div id="carouselExampleFade" class="carousel slide carousel-fade"
		data-bs-ride="carousel" data-bs-interval="3000">
		<div class="carousel-inner">
			<div class="carousel-item active">
				<img src="img/b1.jpg" class="d-block" alt="Book 1">
				<div class="carousel-caption">
					<h2>
						<i class="fa-solid fa-book"></i>Book Store Management System
					</h2>
				</div>
			</div>
			<div class="carousel-item">
				<img src="img/b2.jpg" class="d-block" alt="Book 2">
				<div class="carousel-caption">
					<h2>
						<i class="fa-solid fa-book"></i>Book Store Management System
					</h2>
				</div>
			</div>
			<div class="carousel-item">
				<img src="img/b3.jpg" class="d-block" alt="Book 3">
				<div class="carousel-caption">
					<h2>
						<i class="fa-solid fa-book"></i>Book Store Management System
					</h2>
				</div>
			</div>
		</div>

		<button class="carousel-control-prev" type="button"
			data-bs-target="#carouselExampleFade" data-bs-slide="prev">
			<span class="carousel-control-prev-icon"></span>
		</button>
		<button class="carousel-control-next" type="button"
			data-bs-target="#carouselExampleFade" data-bs-slide="next">
			<span class="carousel-control-next-icon"></span>
		</button>
	</div>

	<!---------------------------- Start Recent Book -------------------------------->

	<div class="container">
		<h3 class="text-center text-dark mt-3">Recent Book</h3>
		<div class="row">
			<%
			try {
				BookDAOImpl dao = new BookDAOImpl(DBConnection.getConn());
				List<BookDtls> list = dao.getRecentBook(); 

				if (list == null || list.isEmpty()) {
					out.println("<h4 class='text-center text-muted'>No Recent Books Available</h4>");
				} else {
					for (BookDtls b : list) {
			%>
			<div class="col-md-3 mt-3">
				<div class="card crd-ho shadow-sm">
					<div class="card-body text-center">
						<img alt="" src="book/<%=b.getPhotoName()%>"
							style="width: 120px; height: 160px" class="img-thumbnail mb-2">
						<h5 class="card-title text-primary"><%=b.getBookName()%></h5>
						<p class="card-text text-muted mb-1">
							Author:
							<%=b.getAuthor()%></p>

						
						<%
						if ("Old".equals(b.getBookCategory())) {
						%>
						<p class="badge bg-warning text-dark">
							Category:
							<%=b.getBookCategory()%></p>
						<%
						} else {
						%>
						<p class="badge bg-info">
							Category:
							<%=b.getBookCategory()%></p>
						<%
						}
						%>

						<div class="d-flex justify-content-center gap-1 mt-2">
							<%
							if ("Old".equals(b.getBookCategory())) {
							%>
							<a href="view_books.jsp?bid=<%=b.getBookId()%>"
								class="btn btn-outline-success btn-sm">View Details</a> <a
								href="#" class="btn btn-outline-danger btn-sm add-cart-btn"><%=b.getPrice()%>
								ks</a>
							<%
							} else {
							%>
							<%
							if (u == null) {
							%>
							<a href="login.jsp" class="btn btn-danger btn-sm">Add to Cart</a>
							<%
							} else {
							%>
							<a href="cart?bid=<%=b.getBookId()%>&uid=<%=u.getId()%>"
								class="btn btn-danger btn-sm add-cart-btn">Add to Cart</a>
							<%
							}
							%>
							<a href="view_books.jsp?bid=<%=b.getBookId()%>"
								class="btn btn-outline-success btn-sm">View</a> <a href="#"
								class="btn btn-outline-danger btn-sm"><%=b.getPrice()%> ks</a>
							<%
							}
							%>
						</div>
					</div>
				</div>
			</div>
			<%
			}
			}
			} catch (Exception e) {
			e.printStackTrace();
			}
			%>
		</div>
		<div class="text-center mt-4">
			<a href="all_recent_book.jsp" class="btn btn-danger btn-sm">View
				All</a>
		</div>
	</div>

	<!---------------------------- End Recent Book -------------------------------->
	<hr>
	<!---------------------------- Start New Book -------------------------------->

	<div class="container">
		<h3 class="text-center text-dark mt-3">New Book</h3>
		<div class="row">
			<%
			try {
				BookDAOImpl dao = new BookDAOImpl(DBConnection.getConn());
				List<BookDtls> list = dao.getNewBook();

				if (list == null || list.isEmpty()) {
					out.println("<h4 class='text-center text-danger'>No Recent Books Available</h4>");
				} else {
					for (BookDtls b : list) {
			%>
			<div class="col-md-3 mt-3">
				<div class="card crd-ho shadow-sm">
					<div class="card-body text-center">
						<img alt="" src="book/<%=b.getPhotoName()%>"
							style="width: 120px; height: 160px" class="img-thumbnail mb-2">
						<h5 class="card-title text-primary"><%=b.getBookName()%></h5>
						<p class="card-text text-muted mb-1">
							Author:
							<%=b.getAuthor()%></p>
						<p class="badge bg-info">
							Category:
							<%=b.getBookCategory()%></p>
						<div class="d-flex justify-content-center gap-1 mt-2">
							<%
							if (u == null) {
							%>
							<a href="login.jsp" class="btn btn-danger btn-sm add-cart-btn">Add to Cart</a>
							<%
							} else {
							%>
							<a href="cart?bid=<%=b.getBookId()%>&uid=<%=u.getId()%>"
								class="btn btn-danger btn-sm">Add to Cart</a>
							<%
							}
							%>

							<a href="view_books.jsp?bid=<%=b.getBookId()%>"
								class="btn btn-outline-success btn-sm">View</a> <a href="#"
								class="btn btn-outline-danger btn-sm"><%=b.getPrice()%> ks</a>
						</div>
					</div>
				</div>
			</div>
			<%
			}
			}
			} catch (Exception e) {
			out.println("<p class='text-danger'>Error: " + e.getMessage() + "</p>");
			}
			%>
		</div>
		<div class="text-center mt-4">
			<a href="all_new_book.jsp" class="btn btn-danger btn-sm">View All</a>
		</div>
	</div>

	<!---------------------------- End New Book -------------------------------->
	<hr>
	<!---------------------------- Start old Book -------------------------------->

	<div class="container" id="old_book_section">
		<h3 class="text-center text-dark mt-3">Old Book</h3>
		<div class="row">
			<%
			try {
				BookDAOImpl dao3 = new BookDAOImpl(DBConnection.getConn());
				List<BookDtls> list3 = dao3.getOldBook();

				if (list3 == null || list3.isEmpty()) {
					out.println("<h4 class='text-center text-muted'>No Old Books Available</h4>");
				} else {
					for (BookDtls b : list3) {
			%>
			<div class="col-md-3 mt-3">
				<div class="card crd-ho shadow-sm">
					<div class="card-body text-center">
						<img alt="" src="book/<%=b.getPhotoName()%>"
							style="width: 120px; height: 160px" class="img-thumbnail mb-2">
						<h5 class="card-title text-primary"><%=b.getBookName()%></h5>
						<p class="card-text text-muted mb-1">
							Author:
							<%=b.getAuthor()%></p>
						<p class="badge bg-warning text-dark">
							Category:
							<%=b.getBookCategory()%></p>

						<div class="d-flex justify-content-center gap-1 mt-2">
							<a href="view_books.jsp?bid=<%=b.getBookId()%>"
								class="btn btn-outline-success btn-sm">View Details</a> <a
								href="#" class="btn btn-outline-danger btn-sm"><%=b.getPrice()%>
								ks</a>
						</div>
					</div>
				</div>
			</div>
			<%
			}
			}
			} catch (Exception e) {
			e.printStackTrace();
			}
			%>
		</div>
		<div class="text-center mt-4">
			<a href="all_old_book.jsp" class="btn btn-danger btn-sm">View All</a>
		</div>
	</div>

	<!---------------------------- End Old Book -------------------------------->

	<c:import url="all_component/footer.jsp"></c:import>
</body>
</html>