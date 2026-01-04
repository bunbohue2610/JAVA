<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thông Báo</title>
    <style>
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f9f9f9;
        }
        .message-box {
            text-align: center;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .message-box h1 {
            font-size: 24px;
            color: #333;
            margin-bottom: 20px;
        }
        .message-box p {
            font-size: 16px;
            margin-bottom: 20px;
            color: #555;
        }
        .message-box a {
            display: inline-block;
            padding: 10px 20px;
            background: linear-gradient(to right, #4c51c7, #5a8cd1); /* Màu xanh đậm hơn */
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(52, 152, 219, 0.3); /* Bóng xanh phía dưới */
            
        }
        .message-box a:hover {
            background: linear-gradient(to right, #4b78a0, #222be3); /* Màu xanh hơi tối hơn khi hover */
            transform: translateY(-3px);
            box-shadow: 0 6px 12px rgba(52, 152, 219, 0.5); /* Tăng bóng khi hover */
            
        }
    </style>
</head>
<body>
    <div class="message-box">
        <h1>${message}</h1>
        <p>Bạn đã đăng ký thành công. Hãy chuyển về trang đăng nhập để tiếp tục!</p>
        <a href="${redirectLink}">Về Trang Đăng Nhập</a>
    </div>
</body>
</html>
