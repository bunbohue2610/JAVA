package Controller;

import java.io.IOException;  
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import aomodal.aobo;
import loaimodal.loaibo;

/**
 * Servlet implementation class xoaController
 */
@WebServlet("/xoaController")
public class xoaController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public xoaController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String ml= request.getParameter("ml");
		String ms= request.getParameter("ms");
		int check=0;
		String xh=null;
		if(ms!="" && ms!=null) {
			aobo sbo= new aobo();
			try {
				check= sbo.xoaao(ms);
			} catch (Exception e) {
				e.printStackTrace();
			}
			if (check!=0) {
				xh="Xóa hàng thành công";
			}else
				xh="Xóa hàng thất bại";
			request.setAttribute("xh",xh);
			response.sendRedirect("xulyHangController");return;
		}
		if(ml!=null && ml!=""){
			loaibo lbo= new loaibo();
			try {
				check=lbo.xoaLoai(ml);
			} catch (Exception e) {
				e.printStackTrace();
			}
			if (check!=0) {
				xh="Xóa hàng thành công";
			}else
				xh="Xóa hàng thất bại";
			request.setAttribute("xh",xh);
			response.sendRedirect("xulyLoaiController");
			return;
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
