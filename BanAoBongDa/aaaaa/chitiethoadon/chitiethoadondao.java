package chitiethoadon;

import java.sql.PreparedStatement;

import ketnoimodal.KetNoi;

public class chitiethoadondao {
	    public int Them(String maao,long soluongmua) throws Exception{
	        KetNoi kn= new KetNoi();
	        kn.ketnoi();
	        String sql=
	        "insert into ChiTietHoaDon(maao,soluongmua,mahoadon) values(?,?,(select max(maHoaDon) as MaxHD from Hoadon))";
	        PreparedStatement cmd= kn.cn.prepareStatement(sql);
	        cmd.setString(1, maao);
	        cmd.setLong(2, soluongmua);
	        int kq=cmd.executeUpdate();
	        cmd.close();
	        kn.cn.close();
	        return kq;
	    }
}

