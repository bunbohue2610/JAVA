<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đăng Ký Tài Khoản</title>
<style>
 body {
  background-color: white;
  display: flex;
  justify-content: center;
  align-items: center;
  height: 90vh;
  margin: 0;
  font-family: 'Arial', sans-serif;
  flex-direction: column;
}

.login {
  background: white;
  text-align: center;
  width: 100%;
  max-width: 500px;
  padding: 20px;
  border-radius: 8px;
}

div.login img {
  height: 100px;
  width: 100px;
  
}

.dn {
  font-size: 28px;
  margin-bottom: 5px;
  color: black;
}

form {
  display: flex;
  flex-direction: column;
  align-items: stretch;
}

label {
  font-size: 14px;
  margin-bottom: 5px;
  text-align: left;
}

input {
  font-size: 14px;
  padding: 10px;
  margin-bottom: 5px;
  border: none;
  border-radius: 10px;
  width: 100%;
  background-color: #f0f1ff;
  transition: all 0.3s ease;
}
input:focus{
  background-color: white; /* Màu nền khi di chuột vào là trắng */
  border: 1px solid; /* Viền màu xanh dương */
  font-size: 17px;
}

button {
  font-size: 16px;
  padding: 10px;
  color: white;
  background: linear-gradient(to right, #4c51c7, #5a8cd1); /* Màu xanh đậm hơn */
  border: none;
  border-radius: 4px;
  cursor: pointer;
  box-shadow: 0 4px 6px rgba(52, 152, 219, 0.3); /* Bóng xanh phía dưới */
  transition: all 0.3s ease; 
}

button:hover {
    font-size: 19px; /* Chữ to lên một chút khi hover */
    box-shadow: 0 6px 12px rgba(52, 152, 219, 0.5); /* Tăng bóng khi hover */
    transform: translateY(-3px); /
    background: linear-gradient(to right, #4b78a0, #222be3); /* Màu xanh hơi tối hơn khi hover */
}

p {
  margin-top: 15px;
  font-size: 14px;
}

p a {
  color: #4c83ff;
  text-decoration: none;
}

p a:hover {
  text-decoration: underline;
}
.footer {
  background-color: #f5f5f5; /* Nền màu xám nhạt */
  padding: 15px;
  text-align: center;
  width: 100%;
  position: fixed;
  bottom: 0;
  left: 0;
}

.footer p {
  font-size: 13px;
  color: #555;
  margin-top: 5px;
}
</style>
</head>
<body>
    <div class="login">
        <img alt="logo" src="anh/anhlogo.png">
        <h1 class="dn">Đăng Ký Tài Khoản</h1>
        <form action="dkcontroller" method="post">
            <label for="hoten">Họ tên:</label>
            <input type="text" id="hoten" name="hoten" placeholder="Họ tên" required>

            <label for="diachi">Địa chỉ:</label>
            <input type="text" id="diachi" name="diachi" placeholder="Địa chỉ" required>

            <label for="sodt">Số điện thoại:</label>
            <input type="text" id="sodt" name="sodt" placeholder="Số điện thoại" required>

            <label for="email">Email:</label>
            <input type="text" id="email" name="email" placeholder="Email" required>

            <label for="tendn">Tên Đăng Nhập:</label>
            <input type="text" id="tendn" name="tendn" placeholder="Tên đăng nhập" required>

            <label for="pass">Mật khẩu:</label>
            <input type="password" id="pass" name="pass" placeholder="Mật khẩu" required>

            <button type="submit">Đăng Ký</button>
        </form>
        <p>Nếu bạn đã có tài khoản, ấn vào đây: <a href="dangnhapController">Đăng nhập</a>.</p>
    </div>
    
    <div class="footer">
    <p>Chào mừng bạn đến với trang web của chúng tôi. Chúng tôi cung cấp các sản phẩm áo quần bóng đá chính hãng với chất lượng cao. Hãy tận hưởng mua sắm và trải nghiệm các sản phẩm yêu thích của bạn!</p>
  </div>
</body>
</html>
