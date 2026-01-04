package Controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import nl.captcha.Captcha;

/**
 * Servlet implementation class admindangnhapController
 */
@WebServlet("/admindangnhapController")
public class admindangnhapController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public admindangnhapController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
            String un= request.getParameter("txtun");
            String pass= request.getParameter("txtpass");
            String tb=null;
            HttpSession session=request.getSession();
           
            Captcha captcha = (Captcha) session.getAttribute(Captcha.NAME);
            request.setCharacterEncoding("UTF-8");
            String answer = request.getParameter("answer");
           
            if(session.getAttribute("dem")!=null){
                int dem=(int)session.getAttribute("dem");
                if(answer!=null)
                if(dem>=3 && !captcha.isCorrect(answer)) {
                       RequestDispatcher rd= request.getRequestDispatcher("dangnhapAdmin.jsp");
                       rd.forward(request, response);                    
                }
            }               
            if(un!=null&&pass!=null){
                dangnhapadminmoal.dangnhapadminbo dnbo= new dangnhapadminmoal.dangnhapadminbo();
                if(dnbo.KtDangNhap(un, pass)!=null){
                   
                    session.setAttribute("dnadmin",un);
                    response.sendRedirect("xulicontroller");return;
                }else {
                    if(session.getAttribute("dem")==null)
                        session.setAttribute("dem",(int)0);
                    int d=(int)session.getAttribute("dem"); d++;
                    session.setAttribute("dem",d);
                    tb="Dang nhap sai";request.setAttribute("tb",tb);
                }
            }
           RequestDispatcher rd= request.getRequestDispatcher("dangnhapadmin.jsp");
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
