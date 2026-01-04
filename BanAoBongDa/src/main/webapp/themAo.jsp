<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>

<style>
    /* Thiết lập kiểu chung cho body */
    body {
        font-family: Arial, sans-serif;
        background-color: #f5f5f5; /* Màu nền sáng */
        margin: 0;
        padding: 0;
    }

    /* Container chính */
    .container {
        background-color: white; /* Nền trắng */
        padding: 30px 50px;
        border-radius: 20px; /* Bo góc nhiều hơn */
        box-shadow: 0 6px 16px rgba(255, 0, 0, 0.3); /* Bóng đổ màu đỏ */
        width: 80%; /* Chiều rộng của container */
        margin: 20px auto; /* Căn giữa trang */
    }

    /* Tiêu đề */
    h3 {
        color: #db0016; /* Màu đỏ đậm */
        text-align: center; /* Căn giữa tiêu đề */
        margin-bottom: 30px;
        font-size: 30px;
    }

    /* Nút quay lại */
    a button {
        background-color: #FF0000; /* Màu nền xanh cho nút quay lại */
        color: white;
        border: none;
        padding: 8px 15px;
        font-size: 14px;
        cursor: pointer;
        border-radius: 8px;
        transition: all 0.3s ease;
    }

    a button:hover {
        background-color: #FF0000;
        transform: scale(1.05);
    }

    /* Thiết lập bảng */
    table {
        width: 100%;
        margin-top: 20px;
        border-collapse: collapse;
    }

    table th, table td {
        padding: 12px;
        text-align: center;
        border: 1px solid #ddd;
    }

    table tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    table th {
        background-color: white; /* Màu nền tiêu đề bảng */
        color: black;
        font-size: 17px;
    }

    /* Nút thêm áo */
    input[type="submit"] {
        background-color: #FF0000; /* Nút thêm áo màu đỏ */
        color: white;
        border: none;
        padding: 10px 20px;
        font-size: 14px;
        cursor: pointer;
        border-radius: 6px;
        transition: all 0.3s ease;
        width: 100%; /* Full width để nút lớn hơn */
    }

    input[type="submit"]:hover {
        background-color: #FF4500; /* Nút thêm áo đổi màu khi hover */
    }

    /* Thêm một chút không gian vào các input */
    input[type="text"], input[type="number"], input[type="file"] {
        width: 100%;
        padding: 10px;
        font-size: 14px;
        border: 1px solid #ccc;
        border-radius: 6px;
        margin-bottom: 10px;
    }

    /* Hiệu ứng phóng to nhẹ cho input */
    input[type="text"]:focus, input[type="number"]:focus, input[type="file"]:focus {
        border-color: #FF0000; /* Màu viền đỏ khi focus */
        box-shadow: 0 0 5px rgba(255, 0, 0, 0.3); /* Thêm bóng đỏ khi focus */
    }
</style>

</head>

<body>
	<div class="container">   
		<h3>THÊM ÁO</h3>
		<a href="xulyHangController"><button>Quay lại</button></a>   
 		<form action="themaoController" enctype="multipart/form-data" method="post">   
 		<table class="table table-bordered">
      		<tr>
 				<td>Mã áo</td>
 				<td><input type="text" name="txtaddms"></td>
 			</tr>
 			<tr>	
 				<td>Tên áo</td>
 				<td><input type="text" name="txtaddts"></td></tr>
 			<tr>
 				<td>Giá</td>
 				<td><input type="number" name="txtaddgia"></td></tr>
 			<tr>
 				<td>Số Lượng</td>
 				<td><input type="number" name="txtaddsl"></td></tr>
 			 			<tr>
 				<td>Ảnh</td>
 				<td><input type="file" name="txtaddanh"></td></tr>
 			<tr>
 				<td>Mã loại</td>
 				<td><input type="text" name="txtaddml"></td></tr>
  			</table>
  			<input type="submit" value="Thêm áo">
 		</form>
 		
	</div>
</body>
</html>
