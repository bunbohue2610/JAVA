package Controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import khachhangmodal.khachhang;
import khachhangmodal.khachhangbo;

/**
 * Servlet implementation class dangnhapController
 */
@WebServlet("/dangnhapController")
public class dangnhapController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public dangnhapController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			 String so1=request.getParameter("a1");
		     String so2=request.getParameter("a2");
		     String tb=null;
		     
		     khachhangbo khbo = new khachhangbo();
		     khachhang kh= khbo.KtDangNhap(so1, so2);
		     
		     if(kh!=null) {
		    	 HttpSession session= request.getSession();	    	 
		    	 session.setAttribute("dn", so1);
		    	 response.sendRedirect("aoController"); return;
		     }else{
		    	 request.setAttribute("tb", tb);    	 
		     }
		
		     RequestDispatcher rd= request.getRequestDispatcher("login.jsp");
			 rd.forward(request, response);	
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
