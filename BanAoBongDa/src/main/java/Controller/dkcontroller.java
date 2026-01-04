package Controller;

import java.io.IOException; 

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dangkimodal.dkbo;

/**
 * Servlet implementation class dkcontroller
 */
@WebServlet("/dkcontroller")
public class dkcontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public dkcontroller() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setAttribute("message", "Đăng ký thành công! Vui lòng đăng nhập.");
		RequestDispatcher dn= request.getRequestDispatcher("dangki.jsp");
	    dn.forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
            request.setCharacterEncoding("UTF-8");
            
            String hoten = request.getParameter("hoten");
            String diachi = request.getParameter("diachi");
            String sodt = request.getParameter("sodt");
            String email = request.getParameter("email");
            String tendn = request.getParameter("tendn");         
            String pass = request.getParameter("pass");
            
            dkbo dkbo = new dkbo();
            int m = dkbo.them(hoten, diachi, sodt, email, tendn, pass);

            request.setAttribute("message", "Đăng ký thành công!");
            request.setAttribute("redirectLink", "login.jsp"); 
            RequestDispatcher dispatcher = request.getRequestDispatcher("dangkitc.jsp");
            dispatcher.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            
        }
	}
	}

