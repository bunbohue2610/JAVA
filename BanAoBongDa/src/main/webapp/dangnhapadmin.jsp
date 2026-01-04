<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<style>
    /* Tổng quan: Cài đặt giao diện cho toàn bộ trang */
    body {
        font-family: Arial; /* Đặt font chữ */
        background-color: #f5f5f5; /* Màu nền */
        margin: 0; /* Xóa khoảng cách ngoài */
        padding: 0; /* Xóa khoảng cách trong */
        display: flex; /* Sử dụng Flexbox để căn chỉnh */
        justify-content: center; /* Căn giữa theo chiều ngang */
        align-items: center; /* Căn giữa theo chiều dọc */
        height: 100vh; /* Chiều cao toàn màn hình */
    }

    /* Thiết kế cho form đăng nhập */
    form {
	    background-color: white;
	    border: 1px solid #ddd;
	    border-radius: 20px;
	    padding: 30px;
	    box-shadow: 0 6px 16px rgba(255, 0, 0, 0.3); /* Bóng đổ màu đỏ */
	    width: 400px;
	}

    /* Thiết kế nhãn (label) */
    form label {
        display: block; /* Đặt nhãn trên dòng riêng */
        margin-bottom: 8px; /* Khoảng cách bên dưới nhãn */
        font-weight: bold; /* Đậm chữ */
        font-size: 12px; /* Cỡ chữ nhỏ hơn */
        color: #808080; /* Màu xám */
    }

    /* Thiết kế tiêu đề của form */
    h1 {
        color: #db0016; /* Màu đỏ đậm */
        text-align: center; /* Căn giữa tiêu đề */
    }

    /* Thiết kế các ô nhập liệu và nút */
    form input[type="text"], form input[type="password"], form input[type="submit"] {
        width: calc(100% - 20px); /* Chiều rộng chiếm 100% trừ padding */
        padding: 12px; /* Khoảng cách bên trong ô nhập liệu */
        margin: 12px 0; /* Khoảng cách trên dưới */
        border: 1px solid #ccc; /* Viền màu xám nhạt */
        border-radius: 8px; /* Bo tròn góc của ô */
        font-size: 14px; /* Cỡ chữ */
    }

    /* Thiết kế nút "Login" */
    form input[type="submit"] {
	    width: 100%; /* Đặt chiều rộng của nút bằng 100% */
	    background: linear-gradient(to right, #ff4d4d, #db0016); /* Gradient đỏ */
	    color: white; /* Màu chữ trắng */
	    border: none; /* Xóa viền mặc định */
	    cursor: pointer; /* Thay con trỏ thành bàn tay khi hover */
	    font-size: 16px; /* Cỡ chữ */
	    transition: all 0.3s ease; /* Hiệu ứng chuyển đổi mượt mà */
	}


    /* Hiệu ứng khi hover vào nút "Login" */
    form input[type="submit"]:hover {
        background: linear-gradient(to right, #db0016, #ff4d4d); /* Đổi gradient khi di chuột */
    }

    /* Thiết kế ảnh (Captcha nếu có) */
    form img {
        display: block; /* Hiển thị trên dòng riêng */
        margin: 20px auto; /* Căn giữa hình ảnh */
        max-width: 100%; /* Đảm bảo ảnh không vượt quá kích thước form */
        height: auto; /* Giữ tỷ lệ ảnh */
    }

    /* Thiết kế thông báo lỗi */
    .message {
        color: red; /* Màu chữ đỏ */
        text-align: center; /* Căn giữa nội dung */
        font-size: 14px; /* Cỡ chữ nhỏ */
    }
</style>
</head>
<body>

<form action="admindangnhapController" method="post">
    <h1>Đăng Nhập Admin</h1> 
    <label for="txtun">Tên Admin:</label> 
    <input type="text" id="txtun" name="txtun"> <br> 
    <label for="txtpass">Mật Khẩu Admin:</label> 
    <input type="password" id="txtpass" name="txtpass"> <br> 

    <% 

    if(session.getAttribute("dem") != null) { 
        int d = (int) session.getAttribute("dem");
        if(d >= 3) { %> 
            <img src="simpleCaptcha.jpg" alt="Captcha" /> <br> 
            <input type="text" name="answer" placeholder="Nhập mã Captcha" /> 
    <%  }
    } %>

    <input type="submit" name="but" value="Login">
</form>
<br>
<div class="message">
    <% 

    String tb = (String) request.getAttribute("tb");
    if(tb != null) out.print(tb); 
    %>
</div>
</body>
</html>
