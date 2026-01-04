<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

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

    /* Tiêu đề chính */
    h1 {
        color: #db0016; /* Màu đỏ đậm */
        text-align: center; /* Căn giữa tiêu đề */
        margin-bottom: 30px;
        font-size: 45px;
    }

    /* Các ô nhập liệu */
    table input[type="text"] {
        width: 100%;
        padding: 10px;
        margin: 10px 0;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
    }

    /* Nút thêm */
    input[type="submit"] {
        background-color: #FF0000; /* Màu nền đỏ */
        color: white;
        border: none;
        padding: 15px 30px;
        font-size: 16px;
        cursor: pointer;
        border-radius: 8px;
        transition: all 0.3s ease;
        width: 100%;
    }

    /* Hiệu ứng hover cho nút */
    input[type="submit"]:hover {
        background: linear-gradient(90deg, #FF4500, #FF6347); /* Gradient đỏ */
        transform: scale(1.1); /* Phóng to nhẹ */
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

    /* Form sửa tên loại */
    form input[type="text"] {
        padding: 8px;
        font-size: 14px;
        margin-right: 10px;
        width: 60%;
        border-radius: 6px;
    }

    input[type="submit"] {
        background-color: #FF0000; /* Màu nền đỏ */
        color: white;
        border: none;
        padding: 8px 16px; /* Giảm kích thước padding */
        font-size: 14px; /* Giảm kích thước chữ */
        cursor: pointer;
        border-radius: 6px;
        transition: all 0.3s ease;
        width: auto; /* Đảm bảo chiều rộng tự động */
        margin-top: 10px; /* Thêm khoảng cách trên nút */
    }

    /* Hiệu ứng hover cho nút thêm và sửa */
    input[type="submit"]:hover {
        background: linear-gradient(90deg, #FF4500, #FF6347); /* Gradient đỏ */
        transform: scale(1.05); /* Hiệu ứng phóng to nhẹ */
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

    /* Căn giữa các nút "Trang Chủ" và "Sửa sản phẩm" */
    .btn-container {
        text-align: center;
        margin: 20px 0;
    }

    .btn-container a {
        display: inline-block;
        margin: 0 15px; /* Khoảng cách giữa các nút */
    }

    .btn-container button {
        background-color: #FF0000; /* Màu nền đỏ */
        color: white;
        border: none;
        padding: 10px 10px;
        font-size: 14px;
        cursor: pointer;
        border-radius: 8px;
        transition: all 0.3s ease;
        width: 200px; /* Đảm bảo chiều rộng nút */
    }

    .btn-container button:hover {
        background: linear-gradient(90deg, #FF4500, #FF6347); /* Gradient đỏ */
        transform: scale(1.1); /* Phóng to nhẹ */
    }
</style>

</head>
<c:if test="${empty sessionScope.dnadmin }">
    <c:import url="dangnhapadmin.jsp"/>
</c:if>
<c:if test="${not empty sessionScope.dnadmin}">

<body>
    <div class="container">   
        <h1>DANH SÁCH LOẠI!</h1>
        <div class="btn-container">
            <a href="aoController" class="left-btn"><button>Trang Chủ</button></a>
            <a href="xulyHangController" class="right-btn"><button>Sửa Sản Phẩm</button></a>
        </div>
        <!-- Form Thêm loại -->
        <form action="themController" method="post">
            <table>
                <tr>
                    <td>Mã loại</td>
                    <td>Tên loại</td>
                </tr>
                <tr>
                    <td><input type="text" name="txtaddml"></td>
                    <td><input type="text" name="txtaddtl"></td>
                </tr>
            </table>
            <input type="submit" name="btnthem" value="Thêm">
        </form>       
        <table class="table table-bordered">
            <center>
                <c:out value="${kq}"/>
                <c:out value="${xh}"/>
                <c:out value="${sh}"/>
            </center>
            <thead>
                <tr>
                    <th>Mã Loại</th>
                    <th>Tên Loại</th>
                    <th></th>
                    <th>Sửa tên loại</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="l" items="${dsloai}">
                    <tr>
                        <td>${l.getMaloai()}</td>
                        <td>${l.getTenloai()}</td>
                        <td><a href="xoaController?ml=${l.getMaloai()}"><button>Xóa</button></a></td>
                        <td>
                            <form action="suaController" method="get">
                                <input type="hidden" value="${l.getMaloai()}" name="txtsuaml">
                                <input type="text" name="txtsuatl">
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
