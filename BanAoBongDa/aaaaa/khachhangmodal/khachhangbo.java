package khachhangmodal;

import java.util.ArrayList;

public class khachhangbo {
	khachhangdao khdao= new khachhangdao();
	khachhang kh;
	ArrayList<khachhang> ds;
	public khachhang KtDangNhap(String tendn, String pass)throws Exception{
		kh = khdao.KtDangNhap(tendn, pass);
		return kh;
		
	}
}
