<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý Admin</title>
    <style>
        /* Thiết lập kiểu cho toàn trang */
        body {
            font-family: Arial, sans-serif; /* Font chữ */
            background-color: #f5f5f5; /* Màu nền sáng */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0; /* Xóa khoảng cách mặc định */
        }

        /* Container chứa nội dung */
        .container {
            text-align: center;
            background: #fff; /* Nền trắng cho container */
            padding: 30px 50px;
            border-radius: 20px; /* Bo góc nhiều hơn */
            box-shadow: 0 6px 16px rgba(255, 0, 0, 0.3); /* Bóng đổ nhẹ */
            width: 400px; /* Chiều rộng container */
        }

        /* Tiêu đề */
        h1 {
            color: #db0016; /* Màu đỏ đậm */
            margin-bottom: 30px;
        }

        /* Thiết lập form và button */
        form {
            margin: 15px 0;
        }

        /* Thiết kế nút button */
        button {
            background: linear-gradient(to right, #ff4d4d, #db0016); /* Gradient đỏ */
            color: #fff; /* Màu chữ trắng */
            border: none;
            padding: 15px 30px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 8px; /* Bo góc cho nút */
            transition: all 0.3s ease; /* Hiệu ứng chuyển đổi */
            width: 100%; /* Đặt chiều rộng của button bằng 100% */
        }

        /* Hiệu ứng hover khi di chuột vào nút */
        button:hover {
            background: linear-gradient(to right, #db0016, #ff4d4d); 
            transform: scale(1); /* Phóng to nhẹ khi hover */
            color: #fff; /* Đảm bảo chữ vẫn là màu trắng */
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Chào mừng Admin</h1>
        <!-- Form quản lý loại -->
        <form action="xulyLoaiController" method="get">
            <button type="submit">Quản lý Loại</button>
        </form>
        <!-- Form quản lý hàng -->
        <form action="xulyHangController" method="get">
            <button type="submit">Quản lý Hàng</button>
        </form>
        <!-- Form quay về trang chủ -->
        <form action="aoController" method="get">
            <button type="submit">Quay về trang chủ</button>
        </form>
    </div>
</body>
</html>
