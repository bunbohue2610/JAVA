package dangnhapadminmoal;

public class dangnhapadminbo {
	dangnhapadmindao dndao= new dangnhapadmindao();
	   public String KtDangNhap(String tendn, String pass) throws Exception{
	       return dndao.KtDangNhap(tendn, pass);
	   }
}
