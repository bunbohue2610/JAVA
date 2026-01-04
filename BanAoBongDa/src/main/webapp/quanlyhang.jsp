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

    /* Nút thêm áo */
    a.button {
        background-color: #FF0000; /* Màu nền đỏ */
        color: white;
        border: none;
        padding: 8px 15px; /* Giảm padding để nút nhỏ hơn */
        font-size: 14px; /* Giảm kích thước chữ */
        cursor: pointer;
        border-radius: 8px;
        transition: all 0.3s ease;
        width: auto; /* Đặt chiều rộng tự động, không cố định */
        display: inline-block;
        margin-right: 15px; /* Khoảng cách giữa các nút */
        text-decoration: none;
    }

    /* Nút về trang chủ */
    a.button-home {
        background-color: #FF0000; /* Màu nền xanh cho nút về trang chủ */
        color: white;
        border: none;
        padding: 8px 15px;
        font-size: 14px;
        cursor: pointer;
        border-radius: 8px;
        transition: all 0.3s ease;
        width: auto; /* Đặt chiều rộng tự động */
        display: inline-block;
        text-decoration: none;
        margin-right: 15px;
    }

    /* Hiệu ứng hover cho các nút */
    a.buttonL {
        background-color: #FF0000; /* Màu nền xanh cho nút về trang chủ */
        color: white;
        border: none;
        padding: 8px 15px;
        font-size: 14px;
        cursor: pointer;
        border-radius: 8px;
        transition: all 0.3s ease;
        width: auto; /* Đặt chiều rộng tự động */
        display: inline-block;
        text-decoration: none;
    }
    a.button:hover, a.button-home:hover , a.buttonL:hover {
        transform: scale(1.05);
    }

    /* Thiết kế bảng */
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

    /* Thêm màu nền cho các hàng */
    table tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    table th {
        background-color: white; /* Màu nền tiêu đề bảng */
        color: black; /* Chữ trắng */
        font-size: 17px;
    }

    /* Thiết kế nút trong bảng */
    table td button {
        background-color: #FF0000; /* Nút xóa màu đỏ */
        color: white;
        border: none;
        padding: 10px 15px;
        font-size: 14px;
        cursor: pointer;
        border-radius: 6px;
        transition: all 0.3s ease;
    }

    table td button:hover {
        background-color: #FF4500; /* Nút xóa đổi màu khi hover */
    }

    /* Hiệu ứng phóng to nhẹ cho nút sửa */
    table td input[type="submit"] {
        background-color: #FF0000;
        color: white;
        border: none;
        padding: 10px 20px;
        font-size: 14px;
        cursor: pointer;
        border-radius: 6px;
        transition: all 0.3s ease;
    }

    table td input[type="submit"]:hover {
        background: linear-gradient(90deg, #FF4500, #FF6347); /* Gradient đỏ */
        transform: scale(1.05);
    }

    /* Đảm bảo bảng có hiệu ứng đẹp và dễ nhìn */
    table.table-bordered {
        border: 1px solid #ddd;
        border-radius: 6px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
    }

    /* Trung tâm nội dung của bảng */
    .center {
        text-align: center;
    }
</style>

</head>
<c:if test="${empty sessionScope.dnadmin }">
	<c:import url="dangnhapadmin.jsp"/>
</c:if>
<c:if test="${not empty sessionScope.dnadmin}">
<body>
	<div class="container">   
		<h3>DANH SÁCH HÀNG</h3>
		<!-- Thêm nút "Thêm áo" và "Về trang chủ" -->
 		<a href="themAo.jsp" class="button">Thêm áo</a>
        <a href="aoController" class="button-home">Về Trang Chủ</a>  
        <a href="xulyLoaiController" class="buttonL">Sửa Loại</a>  
 		<table class="table table-bordered">
		<center>
			<c:out value="${th}"/>
		</center>
    	<thead>
      		<tr>
 				<td>Mã áo</td>
 				<td>Tên áo</td>
 				<td>Giá</td>
 				<td>Số Lượng</td>
 				<td>Ảnh</td>			
 				<td>Mã loại</td>
 			</tr>
   		</thead>
    	<tbody>
    	<c:forEach var="s" items="${dsao}">
      	<tr>
        	<td>${s.getMaao()}</td>
        	<td>${s.getTenao()}</td>
        	<td>${s.getGia()}</td>
        	<td>${s.getSoluong() }</td>
        	<td><img src="${s.getAnh()}" style="height: 125px; width: 100px; "></td>
        	<td>${s.getMaloai()}</td>     	
        	<td><a href="xoaController?ms=${s.getMaao()}"><button>Xóa</button></a></td>
        	<td>
        		<form action="suaAo.jsp" method="get" >
        			<input type="hidden" name="txtsuams" value="${s.getMaao()}">
        			<input type="hidden" name="txtsuats" value="${s.getTenao()}">
        			<input type="hidden" name="txtsuagia" value="${s.getGia()}">
        			<input type="hidden" name="txtsuasl" value="${s.getSoluong()}">
        			<input type="hidden" name="txtsuaanh" value="${s.getAnh()}">
        			<input type="hidden" name="txtsuaml" value="${s.getMaloai()}">
        			<input type="submit" value="Sửa">
        		</form>
        	</td>
      	</tr>
      	</c:forEach>
    </tbody>
  </table>
	</div>
</body>
</c:if>
</html>
