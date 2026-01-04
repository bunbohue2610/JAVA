<%@page import="lichsu.lichsumodal"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lịch sử mua hàng</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 800px;
            margin: 50px auto;
            background-color: #fff;
            padding: 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            text-align: center;
        }
        h3 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }
        .table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        .table th, .table td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }
        .table th {
            background-color:  #292929;
            color: white;
            text-transform: uppercase;
        }
        .table tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        .table tr:hover {
            background-color: #e9e9e9;
        }
        .back-home {
	        display: inline-block;
	        margin: 20px 0;
	        padding: 10px 20px;
	        background: linear-gradient(to right, #4c51c7, #5a8cd1);
	        color: white;
	        text-decoration: none;
	        border-radius: 5px;
	        text-align: center;
	        font-weight: bold;
	        transition: background-color 0.3s ease, transform 0.2s ease;
	        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
	    }

	    .back-home:hover {
	        background: linear-gradient(to right, #4b78a0, #222be3);
	        transform: scale(1.05);
	        box-shadow: 0 6px 10px rgba(0, 0, 0, 0.15);
	    }

	    .back-home:active {
	        background-color: #1f1f1f;
	        transform: scale(0.98);
	    }
    </style>
</head>
<body>
    <div class="container">   
        <h3>Lịch sử mua hàng:</h3>
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>Tên Sách</th>
                    <th>Số Lượng Mua</th>
                    <th>Giá</th>
                    <th>Thành tiền</th>
                    <th>Ngày Mua</th>
                    <th>Đã Mua</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="l" items="${ls}">
                    <tr>
                        <td>${l.gettenao()}</td>
                        <td>${l.getsoluongMua()}</td>
                        <td>${l.getgia()}</td>
                        <td>${l.getthanhtien()}</td>
                        <td>${l.getngaymua()}</td>
                        <td>${l.isdamua()}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
         <a href="aoController" class="back-home">Trang Chủ</a>
    </div>
</body>
</html>
