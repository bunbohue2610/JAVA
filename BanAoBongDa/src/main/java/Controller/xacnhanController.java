package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import giohang.giohangbo;


@WebServlet("/xacnhanController")
public class xacnhanController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public xacnhanController() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            // Kiểm tra xem khách hàng đã đăng nhập chưa
            if (session.getAttribute("dn") == null) { // Chưa đăng nhập
                response.sendRedirect("dangnhapController");
            } else {
            	giohangbo gh = (giohangbo) request.getSession().getAttribute("gh");
            	request.getSession().removeAttribute("gh");
                response.sendRedirect("datHangThanhCong.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
