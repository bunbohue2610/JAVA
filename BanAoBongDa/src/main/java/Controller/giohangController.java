package Controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import giohang.giohangbo;


/**
 * Servlet implementation class giohangController
 */
@WebServlet("/giohangController")
public class giohangController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public giohangController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			HttpSession session=request.getSession(); 
			if(session.getAttribute("dn")==null)//Chua dang nhap
	             response.sendRedirect("dangnhapController");
	         else {	
			String maao= request.getParameter("ma");
	        String tenao= request.getParameter("ta");
	        String gia= request.getParameter("gia");
	        String anh = request.getParameter("anh");
	        if(maao!=null&&tenao!=null&&gia!=null){
		         giohangbo gh= null;
		         if(session.getAttribute("gh")==null){
		        	 gh= new giohangbo();
		        	 session.setAttribute("gh",gh);
		         }
		         gh=(giohangbo) session.getAttribute("gh");
		         gh.Them(maao, tenao, Long.parseLong(gia), (long)1,anh);
		         session.setAttribute("gh",gh);
		         session.setAttribute("notification", "Đã thêm vào giỏ hàng!");
		            
		            // Chuyển hướng về trang chính hoặc trang hiện tại
		            response.sendRedirect("aoController");
	        }
	         }
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
