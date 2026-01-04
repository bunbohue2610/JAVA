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
 * Servlet implementation class suaController
 */
@WebServlet("/suaController")
public class suaController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public suaController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("utf-8");
		response.setCharacterEncoding("utf-8");
		String ml= request.getParameter("txtsuaml");
		String tb= null;
		if(ml!=null && ml!="") {
			String tl= request.getParameter("txtsuatl");
			if(tl!=null && tl!="") {
				int check=0;
				loaibo lbo= new loaibo();
				try {
					check=lbo.suaLoai(ml, tl);
				} catch (Exception e) {
					e.printStackTrace();
				}
				if(check>0)
					tb="Sửa loại thành công";
				else
					tb="Sửa loại thất bại";
			}
			request.setAttribute("sh", tb);
			
		}
		RequestDispatcher rd= request.getRequestDispatcher("xulyLoaiController");
		rd.forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
