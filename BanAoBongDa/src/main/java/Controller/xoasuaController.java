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
 * Servlet implementation class xoasuaController
 */
@WebServlet("/xoasuaController")
public class xoasuaController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public xoasuaController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session= request.getSession();  
		   String ms= request.getParameter("ms");
	       String mssua= request.getParameter("mssua");
	       String sl= request.getParameter("txtsl");
	       String anh = request.getParameter("anh");
	       
	       giohangbo gh=(giohangbo)session.getAttribute("gh");
	       if(gh!=null){
	    	   if(ms!=null) gh.xoa(ms);
	    	   if(mssua!=null) 
	    		   gh.Them(mssua, "", (long)0, Long.parseLong(sl), anh);
	    	   session.setAttribute("gh", gh);
	    	   response.sendRedirect("htgioController");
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
