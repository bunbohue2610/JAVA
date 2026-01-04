<%@page import="aomodal.ao"%>
<%@page import="loaimodal.loai"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>15C1 Shop</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<style>

/* Tổng quan cho phần nav */
.head {
    background-color: #ffffff; /* Màu nền trắng */
    display: flex;
    justify-content: center; /* Căn giữa các mục */
    padding: 10px 20px;
    font-family: Arial, sans-serif;
}
.head img {
    height: 100px; /* Ảnh sẽ không vượt quá chiều cao của nav */
    width: 105px; /* Chiều rộng tự động điều chỉnh để giữ tỷ lệ */
    object-fit: contain; /* Đảm bảo ảnh được co dãn hợp lý */
}

/* Container bên trong */
.head div {
    width: 100%;
    max-width: 1200px; /* Độ rộng tối đa */
}

/* Tùy chỉnh danh sách ul */
.head ul {
    list-style: none; /* Xóa dấu chấm */
    display: flex; /* Hiển thị ngang */
    justify-content: space-between; /* Giãn cách đều các mục */
    align-items: center; /* Căn giữa theo chiều dọc */
    margin: 0;
    padding: 0;
}

/* Các mục li */
.head li {
    margin: 0 15px; /* Khoảng cách giữa các mục */
    position: relative; /* Hỗ trợ hiệu ứng hover sau này */
}

/* Link (thẻ a) trong li */
.head li a {
    text-decoration: none; /* Xóa gạch chân */
    color: #000; /* Màu đen cho icon */
    font-size: 18px; /* Kích thước chữ */
    transition: color 0.3s ease; /* Hiệu ứng chuyển đổi màu */
}

/* Hiệu ứng hover cho link */
.head li a:hover {
    color: #00529f; /* Màu xanh đậm khi hover */
}

/* Icon font-awesome */
.head li a i {
    font-size: 20px; /* Kích thước icon */
}

/* Phần tìm kiếm */
.head form {
    display: flex;
    flex-direction: column; /* Các phần tử theo cột */
    align-items: center; /* Căn giữa theo chiều ngang */
}

.head form input[type="text"] {
    padding: 10px;
    border-radius: 10px;
    width: 350px;
}

.head form input[type="text"]:hover {
    border: 1px solid #00529f; /* Màu xanh đậm hơn khi hover */
}

/* Tạo khoảng cách cho icon giỏ hàng và người dùng */
.head li a i.fa-cart-shopping,
.head li a i.fa-user {
    margin-left: 10px;
}

 .container {
        width: 100%;
    }
    .menu {
        display: flex; /* Hiển thị menu theo hàng ngang */
        justify-content: center; /* Canh giữa menu */
        align-items: center; /* Căn giữa các item theo chiều dọc */
        background-color: white; /* Màu nền xám nhạt */
        padding: 20px 0; /* Khoảng cách giữa các item và cạnh của menu */
        border-bottom: 1px solid #ddd;
        font-family: Arial, sans-serif; /* Đường viền trên thanh menu */
    }

    /* Định dạng cho các item trong menu */
    .menu-item {
        position: relative; /* Đặt vị trí relative để dùng ::after */
    color: gray; /* Màu chữ */
    font-size: 20px; /* Kích thước chữ */
    text-decoration: none; /* Loại bỏ gạch chân */
    margin: 0 20px; /* Khoảng cách giữa các item */
    transition: color 0.7s ease; /* Hiệu ứng chuyển màu khi hover */
    }
    .menu-item::after {
    content: ''; /* Nội dung rỗng để tạo line */
    position: absolute;
    bottom: -5px; /* Vị trí của line */
    left: 0;
    width: 0; /* Line ban đầu ẩn */
    height: 3px; /* Độ dày của line */
    background-color: black; /* Màu của line */
    transition: width 0.3s ease; /* Hiệu ứng mở rộng line */
}

    /* Màu sắc khi hover */
    .menu-item:hover::after {
    width: 100%; /* Khi hover, line chạy hết chiều dài */
}
   .hang {
        display: grid;
        grid-template-columns: repeat(4, 1fr); /* Chia thành 4 cột */
        gap: 15px; /* Khoảng cách giữa các phần tử */
        font-family: Arial, sans-serif; /* Khoảng cách giữa các phần tử */
        margin: 0 auto; /* Căn giữa lưới */
        max-width: 1200px; /* Giới hạn chiều rộng của lưới */
        margin-top: 20px;
    }

    .hang-item {
        text-align: center; /* Căn giữa nội dung */
        border: 1px solid #ddd; /* Đường viền nhẹ */
        padding: 10px;
        border-radius: 20px; /* Bo góc */
        background-color: white;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); /* Hiệu ứng đổ bóng */
        transition: transform 0.3s, box-shadow 0.3s;/* Màu nền nhạt */
        
    }
    .hang-item:hover {
        transform: translateY(-5px); /* Dịch chuyển lên trên khi hover */
        box-shadow: 0 8px 12px rgba(0, 0, 0, 0.2); /* Đổ bóng mạnh hơn */
    }

    .hang-item img {
        width: auto;
	    max-height: 250px; /* Giới hạn chiều cao hình ảnh */
	    margin-bottom: 12px; /* Khoảng cách dưới hình ảnh */
	    transition: transform 0.3s ease;
    }
    .hang-item:hover img {
    transform: scale(0.9); /* Phóng to hình ảnh lên 1.2 lần */
    }
    .hang-item strong {
    display: block;
    font-size: 16px;
    color: #333; /* Màu chữ đậm */
    margin-bottom: 8px;
	}
	.hang-item div {
	    font-size: 14px;
	    color: #555; /* Màu chữ phụ */
	}
	.anhbia {
    display: flex;
    justify-content: center;
    margin-top: 1px; /* Khoảng cách giữa container và ảnh */	
	}

	.anhbia img {
    width: 100%; /* Ảnh chiếm toàn bộ chiều rộng của container */
    object-fit: cover; /* Giới hạn chiều rộng tối đa */
    height: 500px; /* Giữ nguyên tỷ lệ ảnh */
    margin: 0 auto; /* Căn giữa ảnh */
    }
   /* Định vị chung */
.user-menu {
    position: relative;
}

.user-menu .dropdown {
    display: none;
    position: absolute;
    top: 140%; /* Đặt menu dưới icon user */
    left: 50%;
    transform: translateX(-50%); /* Căn giữa theo chiều ngang */
    background-color: #333; /* Nền tối */
    border-radius: 5px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
    width: 100px;
    z-index: 10;
    text-align: center;
    color: white;
    font-family: Arial, sans-serif;
}

/* Hiển thị menu */
.user-menu:hover .dropdown {
    display: block;
}

/* Tạo mũi tên tam giác */
.user-menu .dropdown .arrow {
    position: absolute;
    top: -10px; /* Đặt phía trên menu */
    left: 53%;
    transform: translateX(-50%);
    width: 0;
    height: 0;
    border-left: 10px solid transparent;
    border-right: 10px solid transparent;
    border-bottom: 10px solid #333; /* Màu nền trùng với menu */
}

/* Định dạng cho các mục menu */
.user-menu .dropdown a {
    display: block;
    padding: 6px 0;
    text-decoration: none;
    color: white;
    font-size: 13px;
    transition: transform 0.3s ease, font-size 0.3s ease;
}

.user-menu .dropdown a:hover {
    transform: scale(1.1); /* Phóng to lên 10% */
    font-size: 14px; 
    color: white;
}

/* Ẩn nút ban đầu, đặt nó bên trên tên áo */
.button-container {
    display: block;
    transform: translateY(-100%); /* Di chuyển nút lên trên */
    opacity: 0; /* Ẩn nút */
    transition: transform 0.4s ease, opacity 0.4s ease; /* Hiệu ứng chuyển động */
    margin-top: 10px;
}

/* Hiển thị nút và di chuyển nó xuống khi hover vào sản phẩm */
.hang-item:hover .button-container {
    transform: translateY(0); /* Di chuyển nút xuống vị trí ban đầu */
    opacity: 1; /* Hiển thị nút */
}

/* Định dạng nút mua hàng */
.buy-button {
    padding: 10px 20px;
    background: linear-gradient(to right, #4c51c7, #5a8cd1); /* Màu xanh đậm hơn */
    color: white; /* Màu chữ */
    border: none;
    border-radius: 5px;
    cursor: pointer;
    transition: background-color 0.3s ease, transform 0.3s ease;
}

.buy-button:hover {
    background: linear-gradient(to right, #4b78a0, #222be3); /* Màu xanh hơi tối hơn khi hover */
    transform: scale(1.1); /* Phóng to nhẹ */
}
.notification {
    position: fixed; /* Cố định vị trí trong màn hình */
    top: 50%; /* Căn giữa theo chiều dọc */
    left: 50%; /* Căn giữa theo chiều ngang */
    transform: translate(-50%, -50%); /* Điều chỉnh vị trí chính giữa */
    background-color: #e1edf5; /* Màu nền trắng */
    color: black; /* Màu chữ xanh lá (thành công) */
    font-size: 20px; /* Kích thước chữ */
    padding: 20px 20px; /* Khoảng cách bên trong */
    border-radius: 10px; /* Bo tròn các góc */
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); /* Đổ bóng */
    text-align: center; /* Căn giữa nội dung */
    z-index: 9999; /* Hiển thị trên cùng */
    display: none; /* Mặc định ẩn */
}

/* Hiệu ứng hiển thị và mờ dần */
.notification.show {
    display: block; /* Hiển thị thông báo */
    animation: fadeOut 1s ease-in-out forwards; /* Hiệu ứng mờ dần sau 5 giây */
}

/* Định nghĩa keyframe cho hiệu ứng */
@keyframes fadeOut {
    0% { opacity: 1; } /* Ban đầu hiển thị hoàn toàn */
    80% { opacity: 1; } /* Giữ nguyên hiển thị */
    100% { opacity: 0; visibility: hidden; } /* Biến mất */
}

.footer {
  background-color: #f5f5f5; /* Nền màu xám nhạt */
  padding: 23px;
  text-align: center;
  width: 100%;
  bottom: 0;
  left: 0;
  margin-top:20px;
}

.footer p {
  font-size: 17px;
  color: #555;
  margin-top: 30px;
}
</style>
</head>
<body>
 
 
<nav class="head">
    <div>
        <ul> 
            <li><a href="aoController"><img src="anh/anhlogo.png"></a></li>
            <li> 
	            <form action="aoController" method="post" class="search-form">
				    <div style="position: relative;">
				        <input type="text" name="txttk" style="padding-left: 30px; height: 30px;">
				        <i class="fa-solid fa-magnifying-glass" style="position: absolute; left: 10px; top: 50%; transform: translateY(-50%); color: gray;"></i>
				    </div>
				</form>

             </li>
            <li> <a href="htgioController"><i class="fa-solid fa-cart-shopping"></i></a> </li>
            <li class="user-menu">
	    <a href="#"><i class="fa-regular fa-user"></i></a>
	    <div class="dropdown">
	        <div class="arrow"></div>
        <% 
            String un = (String) session.getAttribute("dn");
            if (un == null) { 
        %>
            <a href="dangnhapController">Đăng nhập</a>
        <% 
            } else { 
        %>
            <a href="#"><%= un %></a>
            <a href="dangxuatcontroller">Đăng xuất</a>
        <% 
            } 
        %>
		    </div>
		</li>
            <li class="abc"> <a href="admindangnhapController"><i class="fa-solid fa-user-gear"></i></a> </li> 
        </ul>
    
    </div>
</nav>

<%
    String notification = (String) session.getAttribute("notification");
    if (notification != null) {
%>
    <div class="notification show">
        <i class="fa fa-check-circle" style="margin-right: 8px;"></i>
        <%= notification %>
    </div>
<%
        session.removeAttribute("notification");
    }
%>

<div class="container">
	<div class="menu">				
     <%
     ArrayList<loai> dsloai= (ArrayList<loai>) request.getAttribute("dsloai");
     for(loai l: dsloai){
    	    %>
    	    <a href="aoController?ml=<%=l.getMaloai()%>" class="menu-item">
			<%=l.getTenloai() %>
			</a>
			<%} %>	    
   </div>
</div>	

<% Boolean isHomepage = (Boolean) request.getAttribute("isHomepage"); %>
<% if (isHomepage != null && isHomepage) { %>
<div class="anhbia">
    <img src="anh/anhbiaaaa.png" alt="anhlon" />
</div>
<% } %>


<% 
    ArrayList<ao> ds = (ArrayList<ao>) request.getAttribute("dsao");
    int n = ds.size();	
%>

<%
    int itemsPerPage = 12; // Số lượng sản phẩm mỗi trang (3 hàng x 4 cột)
    int currentPage = request.getParameter("page") != null ? Integer.parseInt(request.getParameter("page")) : 1;
    int totalItems = ds.size(); // Tổng số sản phẩm
    int totalPages = (int) Math.ceil((double) totalItems / itemsPerPage); // Tổng số trang

    // Tính toán vị trí bắt đầu và kết thúc
    int startIndex = (currentPage - 1) * itemsPerPage;
    int endIndex = Math.min(startIndex + itemsPerPage, totalItems);
%>

<div class="hang">
    <% for (int i = startIndex; i < endIndex; i++) { 
        ao s = ds.get(i);
    %>
    <div class="hang-item">
        <img src="<%=s.getAnh() %>">
        <div><strong><%=s.getTenao() %></strong></div>
        <div>Giá: <%=s.getGia() %></div>
        <div class="button-container">
            <a href="giohangController?ma=<%=s.getMaao()%>&ta=<%=s.getTenao()%>&gia=<%=s.getGia()%>&anh=<%=s.getAnh()%>" class="buy-button" style="text-decoration: none;">
                Mua hàng
            </a>
        </div>
    </div>
    <% } %>
</div>    
 
 <div class="pagination" style="text-align: center; margin: 20px 0;">
    <% if (currentPage > 1) { %>
        <a href="aoController?page=<%=currentPage - 1%>" class="pagination-button" style="margin-right: 10px; padding: 10px 20px; background-color: #4c51c7; color: white; border-radius: 5px; text-decoration: none;">« Trước</a>
    <% } %>
    <% if (currentPage < totalPages) { %>
        <a href="aoController?page=<%=currentPage + 1%>" class="pagination-button" style="padding: 10px 20px; background-color: #4c51c7; color: white; border-radius: 5px; text-decoration: none;">Tiếp »</a>
    <% } %>
</div>
  
  <div class="footer">
    <p>Chào mừng bạn đến với trang web của chúng tôi. Chúng tôi cung cấp các sản phẩm áo quần bóng đá chính hãng với chất lượng cao. Hãy tận hưởng mua sắm và trải nghiệm các sản phẩm yêu thích của bạn!</p>
  </div>       
		   
     
</body>
</html>