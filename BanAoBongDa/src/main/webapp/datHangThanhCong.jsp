<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
 <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            margin-top: 100px;
        }
        h1 {
            color: #5a8cd1;
            font-size: 36px;
        }
        p {
            font-size: 18px;
            color: #555;
        }
        a {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            text-decoration: none;
            background: linear-gradient(to right, #4c51c7, #5a8cd1);
            color: white;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        a:hover {
            background: linear-gradient(to right, #4b78a0, #222be3);
            transform: scale(1.05);
        }
    </style>
</head>
<body> 
       <h1>Đặt hàng thành công!</h1>
    <p>Cảm ơn bạn đã đặt hàng. Chúng tôi sẽ gửi hàng đến cho bạn trong thời gian sớm nhất!</p>
    <a href="aoController">Trở về trang chủ</a>
</body>
</html>