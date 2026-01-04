package Controller;

import java.io.File;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import aomodal.ao;
import aomodal.aobo;
import loaimodal.loai;
import loaimodal.loaibo;


/**
 * Servlet implementation class themaoController
 */
@WebServlet("/themaoController")
public class themaoController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public themaoController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("utf-8");
		response.setCharacterEncoding("utf-8");
		response.setContentType("text/html; charset=utf-8");
		String ms = null,ts = null,gia= null, sl = null, anh= null,ml = null,tb =null;
		DiskFileItemFactory factory = new DiskFileItemFactory();
		DiskFileItemFactory fileItemFactory = new DiskFileItemFactory();
		ServletFileUpload upload = new ServletFileUpload(fileItemFactory);
		String dirUrl1 = request.getServletContext().getRealPath("") +  File.separator + "anh";
		response.getWriter().println(dirUrl1);
		
		if(request.getContentLength()<=0 ) {//Chay lan dau chua co du lieu
			RequestDispatcher rd=request.getRequestDispatcher("themAo.jsp");
			rd.forward(request, response);
		}else {

			List<FileItem> fileItems = null;
			try {
				fileItems = upload.parseRequest(request);
			} catch (FileUploadException e) {
				e.printStackTrace();
			}//Lấy về các đối tượng gửi lên
			//duyệt qua các đối tượng gửi lên từ client gồm file và các control
			for (FileItem fileItem : fileItems) {
 			 if (!fileItem.isFormField()) {//Nếu ko phải các control=>upfile lên
				// xử lý file
				String nameimg = fileItem.getName();
				if (!nameimg.equals("")) {
			           //Lấy đường dẫn hiện tại, chủ ý xử lý trên dirUrl để có đường dẫn đúng
					String dirUrl = request.getServletContext().getRealPath("") +  File.separator;
					File dir = new File(dirUrl);
					if (!dir.exists()) {//nếu ko có thư mục thì tạo ra
						dir.mkdir();
					}
				           anh = "anh" + File.separator + nameimg;
				           File file = new File(dirUrl+anh);//tạo file
				            try {
				               fileItem.write(file);//lưu file
							 } catch (Exception e) {
							    e.printStackTrace();
							}
			}
		 }
			else 
			{
				String tentk=fileItem.getFieldName();
				if(tentk.equals("txtaddms"))
					ms= fileItem.getString("UTF-8");
				if(tentk.equals("txtaddts"))
					ts= fileItem.getString("UTF-8");
				if(tentk.equals("txtaddgia"))
					gia= fileItem.getString("UTF-8");
				if(tentk.equals("txtaddsl"))
					sl= fileItem.getString("UTF-8");
				if(tentk.equals("txtaddml"))
					ml= fileItem.getString("UTF-8");
			}
			}
			
			if (ms!=null) {
				aobo sbo= new aobo();
			    ao s=null;
				loaibo lbo = new loaibo();
				loai check = null;
				try {
					check = lbo.getLoai(ml);
					
				} catch (Exception e) {
					e.printStackTrace();
				}
				try {
					 s= sbo.getao(ms);
					 
				} catch (Exception e) {
					e.printStackTrace();
				}
				if (s == null && check!=null ) {
					try {
						sbo.themao(ms, ts, Long.parseLong(gia), Long.parseLong(sl), anh, ml);
					} catch (Exception e) {
						e.printStackTrace();
					}
					tb="Thêm sản phẩm thành công";
				}else if(s!=null) {
					tb="Sản phẩm đã tồn tại";
				}else {
					tb="Mã loại chưa tồn tại";
				}
					
			}
			
		}
		request.setAttribute("th", tb);
		RequestDispatcher rd= request.getRequestDispatcher("xulyHangController");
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
