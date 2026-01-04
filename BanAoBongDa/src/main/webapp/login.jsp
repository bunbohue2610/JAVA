<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Đăng Nhập</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<style>
 body {
  background-color: white; /* Màu nền tổng thể của trang */
  display: flex; /* Sử dụng Flexbox để căn giữa nội dung */
  justify-content: center; /* Căn giữa theo chiều ngang */
  align-items: center; /* Căn giữa theo chiều dọc */
  height: 80vh; /* Chiều cao bằng toàn bộ màn hình */
  margin: 0; /* Loại bỏ khoảng cách mặc định của trình duyệt */
  font-family: 'Arial', Rounded MT Bold; /* Phông chữ chính của trang */
  flex-direction: column; /* Sắp xếp nội dung theo cột */
}

.login {
  background: white; /* Màu nền của khung đăng nhập */
  text-align: center; /* Căn giữa nội dung text trong khung */
  width: 100%; /* Chiếm toàn bộ chiều rộng của khung cha */
  max-width: 400px; /* Đặt chiều rộng tối đa để giới hạn kích thước */
}

.dn {
  font-size: 45px; /* Kích thước chữ lớn cho tiêu đề */
  margin-bottom: 10px; /* Khoảng cách dưới tiêu đề */
  color: black; /* Màu chữ tối, dễ nhìn */
}

.tdn, .mk {
  color: black; /* Màu chữ xám nhạt cho phần nhãn */
  font-size: 19px; /* Kích thước chữ nhỏ hơn cho nhãn */
  text-align: left;
   margin-top:20px; /* Căn trái văn bản */
}

.form-control {
    margin-top: 10px; /* Khoảng cách giữa các ô nhập liệu */
    background-color: #f0f1ff; /* Màu nền xám nhạt */
    border: none; /* Không có viền mặc định */
    border-radius: 10px; /* Bo tròn nhẹ */
    height: 55px;
    font-size: 15px; /* Kích thước chữ mặc định */
    transition: all 0.3s ease; /* Thêm hiệu ứng chuyển đổi mượt mà */
}
.form-control:focus {
    background-color: white; /* Màu nền khi di chuột vào là trắng */
    border: 1px solid #263fbd; /* Viền màu xanh dương */
    font-size: 17px; /* Kích thước chữ khi di chuột vào */
  }

.cc{
    font-size: 21px;
    color: black;
}

.dnn {
    background: linear-gradient(to right, #4c51c7, #5a8cd1); /* Màu xanh đậm hơn */
    border: none;
    color: white;
    padding: 15px;
    margin-top: 20px;
    width: 100%;
    border-radius: 5px;
    font-weight: bold;
    font-size: 18px;
    box-shadow: 0 4px 6px rgba(52, 152, 219, 0.3); /* Bóng xanh phía dưới */
    transition: all 0.3s ease; /* Thêm hiệu ứng chuyển đổi */
  }

.dnn:hover {
    background: linear-gradient(to right, #4b78a0, #222be3); /* Màu xanh hơi tối hơn khi hover */
    font-size: 19px; /* Chữ to lên một chút khi hover */
    box-shadow: 0 6px 12px rgba(52, 152, 219, 0.5); /* Tăng bóng khi hover */
    transform: translateY(-3px); /* Nút nhấc lên một chút khi hover */
  }	

.tb {
  color: red; /* Màu chữ đỏ để nổi bật thông báo lỗi */
  margin-top: 15px; /* Khoảng cách trên thông báo lỗi */
  font-size: 14px; /* Kích thước chữ nhỏ hơn cho thông báo */
}

.footer {
  background-color: #f5f5f5; /* Nền màu xám nhạt */
  padding: 20px;
  text-align: center;
  width: 100%;
  position: fixed;
  bottom: 0;
  left: 0;
}

.footer p {
  font-size: 13px;
  color: #555;
  margin-top: 20px;
}
</style>
</head>

<body>

<img alt="logo" src="anh/anhlogo.png" style="height: 100px; width: 100px; margin-bottom: 20px;">

  <div class="login">
    <h4 class="dn">Welcome!</h4>
     <p class="cc">Đăng nhập vào tài khoản của bạn:</p>
     
    <form action="dangnhapController" method="post">
    
      <p class="tdn">Tên đăng nhập:</p>
      
      <input class="form-control" type="text" name="a1" placeholder="Tên đăng nhập">
      
      <p class="mk">Mật khẩu:</p>
      
      <input class="form-control" type="password" name="a2" placeholder="Mật khẩu">
      
      <button class="dnn" type="submit">Đăng nhập</button>
    </form>
    
    <p style="margin-top: 15px;">Nếu bạn chưa có tài khoản, ấn vào đây: <a href="dkcontroller" style="color: #007bff; text-decoration: none;">Đăng kí</a>.</p>
    
    <% String tb = (String) request.getAttribute("tb"); 
       if (tb != null) { %>
       <div class="tb"><%= tb %></div>
    <% } %>
  </div>
  
  <div class="footer">
    <p>Chào mừng bạn đến với trang web của chúng tôi. Chúng tôi cung cấp các sản phẩm áo quần bóng đá chính hãng với chất lượng cao. Hãy tận hưởng mua sắm và trải nghiệm các sản phẩm yêu thích của bạn!</p>
  </div>
</body>
</html>
