<%@page import="giohang.hang"%>
<%@page import="giohang.giohangbo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Giỏ hàng</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />

<style>

body{
    font-family: Arial, sans-serif;
}

.head {
    background-color: #ffffff; /* Màu nền trắng */
    display: flex;
    justify-content: center; /* Căn giữa các mục */
    padding: 10px 20px;
    font-family: Arial, sans-serif;
    border-bottom: 1px solid #c4c4c4;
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


.order-button {
    margin-top: 20px; /* Thêm khoảng cách phía trên */
    text-align: center; /* Căn giữa nút */
}

.order-button input[type="submit"] {
    padding: 10px 20px; /* Tăng kích thước nút */
    background: linear-gradient(to right, #4c51c7, #5a8cd1); /* Màu xanh đậm hơn */
    color: white; /* Màu chữ trắng */
    font-size: 16px; /* Tăng kích thước chữ */
    border: none; /* Xóa đường viền */
    border-radius: 5px; /* Bo tròn góc */
    cursor: pointer; /* Thay đổi con trỏ khi hover */
    box-shadow: 0 4px 6px rgba(52, 152, 219, 0.3);
    transition: background-color 0.3s ease; /* Hiệu ứng chuyển màu */
}

.order-button input[type="submit"]:hover {
    box-shadow: 0 6px 12px rgba(52, 152, 219, 0.5); /* Tăng bóng khi hover */
    transform: translateY(-3px); 
    font-size: 19px;
    background: linear-gradient(to right, #4b78a0, #222be3); /* Màu xanh hơi tối hơn khi hover */
}
 .hang {
    display: grid; /* Sử dụng layout dạng lưới */
    grid-template-columns: repeat(4, 1fr); /* Chia thành 5 cột có chiều rộng bằng nhau */
    gap: 2px; /* Tạo khoảng cách 2px giữa các phần tử con */
    font-family: Arial, sans-serif; /* Font chữ mặc định */
    margin: 0 auto; /* Căn giữa lưới theo chiều ngang */
    max-width: 1300px; /* Giới hạn chiều rộng tối đa của lưới */
    margin-top: 10px; /* Tạo khoảng cách phía trên lưới */
    margin-bottom: 30px;
}

.hang-item {
    text-align: center; /* Căn giữa nội dung trong phần tử */
    border: 1px solid #ddd; /* Tạo đường viền nhẹ màu xám nhạt */
    padding: 10px; /* Tạo khoảng cách bên trong phần tử */
    border-radius: 20px; /* Bo tròn các góc phần tử */
    background-color: white; /* Đặt màu nền trắng */
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); /* Hiệu ứng đổ bóng nhẹ */
    transition: transform 0.3s, box-shadow 0.3s; /* Hiệu ứng chuyển động mượt khi hover */
}

.hang-item:hover {
    transform: translateY(-5px); /* Dịch chuyển phần tử lên trên khi hover */
    box-shadow: 0 8px 12px rgba(0, 0, 0, 0.2); /* Tăng độ mạnh của hiệu ứng đổ bóng */
}

.hang-item img {
    width: auto; /* Đặt chiều rộng tự động */
    max-height: 250px; /* Giới hạn chiều cao tối đa */
    margin-bottom: 6px; /* Tạo khoảng cách bên dưới hình ảnh */
    transition: transform 0.3s ease; /* Thêm hiệu ứng chuyển động khi hover */
}

.hang-item:hover img {
    transform: scale(0.6); /* Thu nhỏ hình ảnh khi hover */
}

.hang-item strong {
    display: block; /* Chuyển thành block để nằm trên một dòng riêng */
    font-size: 15px; /* Đặt kích thước font chữ */
    color: #333; /* Màu chữ đậm */
    margin-bottom: 8px; /* Tạo khoảng cách bên dưới tiêu đề */
}

.hang-item div {
    font-size: 14px; /* Đặt kích thước font chữ nhỏ hơn */
    color: #555; /* Màu chữ nhạt hơn so với tiêu đề */
}
.hang-item {
    position: relative; /* Để có thể sử dụng vị trí tương đối cho các phần tử con */
}

.hang-item .delete-button {
    position: absolute; /* Định vị tuyệt đối trong phần tử cha */
    top: 10px; /* Cách mép trên 10px */
    right: 10px; /* Cách mép phải 10px */
    color: black; /* Màu đen cho nút xóa */
    font-size: 16px; /* Kích thước biểu tượng */
    cursor: pointer; /* Con trỏ chuột dạng "clickable" */
    transition: color 0.3s ease; /* Hiệu ứng chuyển màu khi hover */
}

.hang-item .delete-button:hover {
    color: red; /* Đổi màu thành đỏ khi hover */
}

.thanhtien {
    font-size: 18px; /* Set font size */
    font-weight: bold; /* Make the text bold */
    color: #333; /* Set text color */
    text-align: center; /* Center align the text */
    margin-top: 20px; /* Add margin to create space between it and the previous div */
    padding: 10px; /* Add padding around the text */
    background-color: #f8f8f8; /* Light background color */
    border: 1px solid #ddd; /* Border around the div */
    border-radius: 10px; /* Rounded corners */
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); /* Light shadow effect */
    max-width: 400px; /* Set a max-width for the div */
    width: 100%; /* Make it responsive */
    margin: 0 auto; /* Center the div */
}
.thanhtien strong {
    color: #28a745; /* Color for the total amount */
}
.header-container {
    display: flex; /* Hiển thị các phần tử theo hàng ngang */
    flex-direction: column; /* Sắp xếp các phần tử theo cột */
    justify-content: center; /* Căn giữa theo chiều dọc */
    align-items: center; /* Căn giữa theo chiều ngang */
    text-align: center; /* Căn chữ giữa */
    margin: 20px auto; /* Tạo khoảng cách bên ngoài và căn giữa */
    position: relative; /* Đảm bảo vị trí của các phần tử con */
}

.header-container h1 {
    margin: 0; /* Xóa khoảng cách mặc định của H1 */
    font-size: 40px;
    color: #4740c9; /* Màu xanh nhạt */
}

.buttonLS {
    background: white; /* Nền màu trắng */
    color: #333; /* Màu chữ xám đậm */
    font-size: 16px;
    text-decoration: none; /* Xóa gạch chân */
    border: 1px solid #ddd; /* Đường viền mỏng */
    border-radius: 5px; /* Bo góc */
    padding: 10px 20px; /* Tạo khoảng cách bên trong */
    cursor: pointer;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); /* Hiệu ứng bóng */
    transition: background-color 0.3s ease, box-shadow 0.3s ease;
    margin-left: 1300px;
}

.buttonLS:hover {
    background: #f7f7f7; /* Nền màu xám khi hover */
    box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2); /* Tăng hiệu ứng bóng khi hover */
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
            <li class="abc"> <a href="dangnhapadmincontroller"><i class="fa-solid fa-user-gear"></i></a> </li> 
        </ul>
    
    </div>
</nav>
 
<div class="header-container">
    <h1>Giỏ hàng</h1>
    <a href="lichsuController" class="buttonLS">Lịch sử mua hàng</a>
</div> 
 
<div class="hang">
 <%
	      	giohangbo gh=(giohangbo)session.getAttribute("gh");
		    if(gh!=null){
		    	for(hang h: gh.ds){ %>
		    	
		    	<div class="hang-item">
		    	
		    	<a href="xoasuaController?ms=<%=h.getMaao()%>" class="delete-button">
			        <i class="fa fa-trash-can"></i>
			    </a>
		    	
		    	<img src="<%=h.getAnh() %>">
		        <div><strong><%=h.getTenao() %></strong></div>
		        <div>Giá: <%=h.getGia() %></div>
		        
		        <div>
                <form action="xoasuaController?mssua=<%= h.getMaao() %>" method="post">
		            <input type="number" name="txtsl">
		   			<input type="submit" name="but1" value="Sửa" class="btn-primary">
					</form>
				</div>
		    	 
		    	</div>
		    	
		    <% 	}
		    }
		%>
 </div>
 
 <div class="thanhtien">
  <%if(gh!=null)out.print("Tổng thành tiền: "+ gh.Tong()); %>       
 </div>
 
<div class="order-button">
    <form action="xacnhanController" method="post">    
        <input type="submit" name="xacnhan" value="Đặt Hàng">
    </form>
</div>


</body>
</html>. 