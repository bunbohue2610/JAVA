package hoadon;

import java.sql.PreparedStatement;

import ketnoimodal.KetNoi;

public class hoadondao {
	public int Them(long makh) throws Exception{
	    KetNoi kn= new KetNoi();
	    kn.ketnoi();
	    String sql=
	    "insert into Hoadon(makh,Ngaymua,damua) values (?,getdate(),0)";
	    PreparedStatement cmd= kn.cn.prepareStatement(sql);
	    cmd.setLong(1, makh);
	    int kq=cmd.executeUpdate();
	    cmd.close();
	    kn.cn.close();
	    return kq;
	}
}
