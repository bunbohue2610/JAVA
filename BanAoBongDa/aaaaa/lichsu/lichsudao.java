package lichsu;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import ketnoimodal.KetNoi;

public class lichsudao {
	public ArrayList<lichsumodal> getLichsu(long makh) throws Exception{
	    ArrayList<lichsumodal> ds= new ArrayList<lichsumodal>();
	    KetNoi kn= new KetNoi();
	    kn.ketnoi();
	    String sql="select * from VLichsu where makh=?";
	    PreparedStatement cmd= kn.cn.prepareStatement(sql);
	    cmd.setLong(1, makh);
	    ResultSet rs= cmd.executeQuery();
	    while(rs.next()) {
	        String tenao=rs.getString("tenao");
	        long soluongMua=rs.getLong("soluongMua");
	        long gia=rs.getLong("gia");;
	        long thanhtien=rs.getLong("thanhtien");;
	        Date ngaymua=rs.getDate("ngaymua");
	        boolean damua=rs.getBoolean("damua");
	ds.add(new lichsumodal(tenao, soluongMua, gia, thanhtien, ngaymua, damua));
	    } rs.close();kn.cn.close();
	    return ds;
	}
}
