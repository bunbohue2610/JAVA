package Controller;

import java.io.IOException;  
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import aomodal.ao;
import aomodal.aobo;


/**
 * Servlet implementation class sachController
 */
@WebServlet("/aoController")
public class aoController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       	
    public aoController() {
        super();
    }
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	   try {
		   loaimodal.loaibo lbo= new loaimodal.loaibo();
		    request.setAttribute("dsloai", lbo.getloai());  
		    request.setCharacterEncoding("utf-8");
			response.setCharacterEncoding("utf-8");
				
		    aobo sbo= new aobo();    
		    ArrayList<ao> ds= sbo.getao();
			String ml=request.getParameter("ml");
			String key=request.getParameter("txttk");
			boolean isHomepage = (ml == null && key == null);
			if(ml!=null) ds=sbo.Timma(ml);
			else
			    if(key!=null) ds=sbo.Tim(key);
			
			request.setAttribute("dsao", ds);
			request.setAttribute("isHomepage", isHomepage);
			RequestDispatcher rd= request.getRequestDispatcher("TC.jsp");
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
