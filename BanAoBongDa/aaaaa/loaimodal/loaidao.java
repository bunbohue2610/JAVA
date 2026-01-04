package loaimodal;

import java.sql.PreparedStatement; 
import java.sql.ResultSet;
import java.util.ArrayList;

import ketnoimodal.KetNoi;


public class loaidao {
	public ArrayList<loai> getloai() throws Exception{
   	 ArrayList<loai> ds= new ArrayList<loai>();
   	 
   	 KetNoi kn= new KetNoi();
   	 kn.ketnoi();
   	 
   	 String sql= "Select * from Loai";
   	 
   	 PreparedStatement cmd= kn.cn.prepareStatement(sql);
   	 ResultSet rs= cmd.executeQuery();
   	 
   	 while(rs.next()) {
   		 
   		 String maloai=rs.getString("maloai");
   		 String tenloai=rs.getString("tenloai");
   		 ds.add(new loai(maloai, tenloai));
   		 
   	 } rs.close();
   	   kn.cn.close();
   	 
   	 return ds;
    }
	public loai getLoai(String ml) throws Exception{
		KetNoi kn= new KetNoi();
		kn.ketnoi();
		String sql="select * from Loai where maloai= ?";
		PreparedStatement cmd= kn.cn.prepareStatement(sql);
		cmd.setString(1, ml);
		ResultSet rs= cmd.executeQuery();
		loai l=null;
		if(rs.next()) {
			String m= rs.getString("maloai");
			String t= rs.getString("tenloai");
			l = new loai(m, t);
		}
		rs.close();
		kn.cn.close();
		return l;
	}
	
	public int XoaLoai(String ml) throws Exception{
		KetNoi kn= new KetNoi();
		kn.ketnoi();
		String sql="delete from Loai where maloai = ?";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, ml);
		return cmd.executeUpdate();
	}
	
	public int ThemLoai(String ml, String tl ) throws Exception{
		loaidao ldo = new loaidao();
		loai l = ldo.getLoai(ml);
		if(l==null){
		KetNoi kn= new KetNoi();
		kn.ketnoi();
		String sql="insert into Loai values(?,?)";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, ml);
		cmd.setString(2, tl);
		return cmd.executeUpdate();
		}
		return 0;
	}
	public int suaLoai(String ml, String tl) throws Exception{
		KetNoi kn= new KetNoi();
		kn.ketnoi();
		String sql= "UPDATE Loai SET tenloai= ? where maloai=? ";
		PreparedStatement cmd= kn.cn.prepareStatement(sql);
		cmd.setString(1, tl);
		cmd.setString(2, ml);
		return cmd.executeUpdate();
	}
}
