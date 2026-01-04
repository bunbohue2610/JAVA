package dangnhapadminmoal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import ketnoimodal.KetNoi;

public class dangnhapadmindao {
	public String KtDangNhap(String tendn, String pass) throws Exception{
	       KetNoi kn = new KetNoi();
	       kn.ketnoi();
	       String sql =
	               "select * from DangNhap where TenDangNhap =? and MatKhau=?";
	       PreparedStatement cmd = kn.cn.prepareStatement(sql);
	       cmd.setString(1, tendn);
	       cmd.setString(2, pass);
	       ResultSet rs = cmd.executeQuery();
	       String kq = null;
	       if(rs.next() == true) {
	           kq=tendn;
	       }
	       rs.close();kn.cn.close();
	       return kq;
	   }
}
