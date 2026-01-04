package Controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import loaimodal.loaibo;

/**
 * Servlet implementation class themController
 */
@WebServlet("/themController")
public class themController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public themController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("utf-8");
		response.setCharacterEncoding("utf-8");
		String ml= request.getParameter("txtaddml");
		if(ml!=null||ml!="") {
			String tl= request.getParameter("txtaddtl");
			String kq=null;
			loaibo lbo= new loaibo();
			int check=0;
			if (ml.trim() !="" && tl.trim()!="") {
				try {
					check=lbo.themLoai(ml, tl);
				} catch (Exception e) {
					e.printStackTrace();
				}
				if (check>0) {
					kq="Thêm loại thành công";
				}else
					kq="Thêm loại thất bại";
			}
			request.setAttribute("kq",kq);
			RequestDispatcher rd= request.getRequestDispatcher("xulyLoaiController");
			rd.forward(request, response);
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
