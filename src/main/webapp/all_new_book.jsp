<%@page import="entity.User"%>
<%@page import="java.util.List"%>
<%@page import="entity.BookDtls"%>
<%@page import="DAO.BookDAOImpl"%>
<%@page import="DB.DBConnection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<style type="text/css">
#toast {
    min-width: 300px;
    position: fixed;
    bottom: 30px;
    left: 50%;
    transform: translateX(-50%);
    background-color: #333;
    color: #fff;
    text-align: center;
    border-radius: 5px;
    padding: 16px;
    z-index: 1000;
    visibility: hidden; /* ပုံမှန်အချိန်မှာ ဖျောက်ထားမယ် */
    box-shadow: 0px 4px 10px rgba(0,0,0,0.3);
}

#toast.display {
    visibility: visible; /* 'display' class ရှိမှ ပြမယ် */
    animation: fadeIn 0.5s, fadeOut 0.5s 1.5s; /* ပေါ်လာပြီး ပြန်ပျောက်သွားမယ့် Animation */
}

@keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
@keyframes fadeOut { from { opacity: 1; } to { opacity: 0; } }
</style>
<title>All New Books</title>
<c:import url="all_component/allCss.jsp" />
</head>
<body style="background-color: #f0f2f5;">

	<c:if test="${not empty addCart}">
        <div id="toast">${addCart}</div>
        <script type="text/javascript">
            $(document).ready(function() {
                showToast();
            });

            function showToast() {
                $('#toast').addClass("display");
                setTimeout(function() {
                    $('#toast').removeClass("display");
                }, 2000);
            }
        </script>
        <%-- ပြပြီးတာနဲ့ Session ကို ဖြုတ်ချမယ် --%>
        <c:remove var="addCart" scope="session" />
    </c:if>

	<c:import url="all_component/navbar.jsp" />

	<div class="container-fluid py-4">
		<div class="row px-lg-5">
			<div class="col-12">
				<h3
					class="text-center mb-4 fw-bold text-uppercase border-bottom pb-2">All
					New Books</h3>
			</div>

			<%
			try {
				BookDAOImpl dao = new BookDAOImpl(DBConnection.getConn());
				List<BookDtls> list = dao.getNewBook(); // DAO ထဲမှာ ဒီ method ဆောက်ထားဖို့လိုပါတယ်
				for (BookDtls b : list) {
			%>
			<div class="col-sm-6 col-md-4 col-lg-3 mb-4">
				<div class="card crd-ho h-100 border-0 shadow-sm">
					<div class="card-body text-center d-flex flex-column">
						<img src="book/<%=b.getPhotoName()%>" class="card-img-top"
							style="width: 100%; height: 200px; object-fit: contain;"
							alt="<%=b.getBookName()%>">
						<h6 class="card-title fw-bold mt-2"><%=b.getBookName()%></h6>
						<p class="text-muted small mb-1">
							Author:
							<%=b.getAuthor()%></p>
						<p class="mb-2">
							<span class="badge rounded-pill bg-primary">New</span>
						</p>
						<%
						// Session ထဲက User object ကို ယူမယ်
						User u = (User) session.getAttribute("userobj");
						%>
						<div class="d-grid gap-2 d-md-block">
							<%
							if (u == null) {
							%>
							<a href="login.jsp" class="btn btn-danger btn-sm">Add to Cart</a>
							<%
							} else {
							%>
							<a href="cart?bid=<%=b.getBookId()%>&uid=<%=u.getId()%>"
								class="btn btn-danger btn-sm">Add to Cart</a>
							<%
							}
							%>

							<a href="view_books.jsp?bid=<%=b.getBookId()%>"
								class="btn btn-success btn-sm"> <i class="fa-solid fa-eye"></i>
								View
							</a>
						</div>
					</div>
				</div>
			</div>
			<%
			}
			} catch (Exception e) {
			e.printStackTrace();
			}
			%>
		</div>
	</div>

	<c:import url="all_component/footer.jsp" />
</body>
</html>