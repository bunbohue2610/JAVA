package aomodal;

import java.sql.Date;  
import java.sql.PreparedStatement; 
import java.sql.ResultSet;
import java.text.SimpleDateFormat;
import java.util.ArrayList;

import ketnoimodal.KetNoi;



public class aodao {
       public ArrayList<ao> getao() throws Exception{
    	   ArrayList<ao> ds= new ArrayList<ao>();
    	   
    	   KetNoi kn = new KetNoi();
    	   kn.ketnoi();
    	   
    	   String sql= "SELECT * FROM Ao";
    	   
    	   PreparedStatement cmd= kn.cn.prepareStatement(sql);
      	   ResultSet rs= cmd.executeQuery();
    	   
      	   while (rs.next()) {	   
      		   String maao= rs.getString("maao");
      		   String tenao= rs.getString("tenao");
      		   Long gia= rs.getLong("gia");
      		   Long soluong= rs.getLong("soluong");
      		   String anh= rs.getString("anh");
      		   String maloai= rs.getString("maloai");
      		   ds.add(new ao(maao, tenao, gia, soluong, anh, maloai));
      	   }
      	   rs.close();
      	   kn.cn.close();
      	   return ds;   
       }
       
       public ao getSach(String ms) throws Exception{
   		KetNoi kn = new KetNoi();
   		kn.ketnoi();
   		String sql="select * from Ao where maao=?";
   		PreparedStatement cmd= kn.cn.prepareStatement(sql);
   		cmd.setString(1, ms);
   		ResultSet rs= cmd.executeQuery();
   		ao s= null;
   		while(rs.next()) {
   		   String maao= rs.getString("maao");
   		   String tenao= rs.getString("tenao");
   		   Long gia= rs.getLong("gia");
   		   Long soluong= rs.getLong("soluong");
   		   String anh= rs.getString("anh");
   		   String maloai= rs.getString("maloai");
   			s= new ao(maao, tenao, gia, soluong, anh, maloai);
   		}
   		rs.close();
   		kn.cn.close();
   		return s;
   	}
       
       public int themao(String maao, String tenao, long gia, long soluong, String anh,
    		   String maloai) throws Exception{
   		KetNoi kn = new KetNoi();
   		kn.ketnoi();
   		String sql="insert into Ao values(?,?,?,?,?,?)";
   		PreparedStatement cmd= kn.cn.prepareStatement(sql);
   			cmd.setString(1, maao);
   			cmd.setString(2, tenao);
   			cmd.setLong(3, gia);
   			cmd.setLong(4, soluong);
   			cmd.setString(5, anh);
   			cmd.setString(6, maloai);
   		return cmd.executeUpdate();
   	}
       
       public int xoaao(String ms) throws Exception{
   		KetNoi kn = new KetNoi();
   		kn.ketnoi();
   		String sql="delete from Ao where maao = ?";
   		PreparedStatement cmd = kn.cn.prepareStatement(sql);
   		cmd.setString(1, ms);
   		return cmd.executeUpdate();
   	}
       
       public int suaao(String maao, String tenao, long gia, long soluong, String anh,
    		   String maloai) throws Exception{
   		KetNoi kn = new KetNoi();
   		kn.ketnoi();
   		String sql="Update Ao set tenao = ?,gia= ?, soluong= ?,anh= ?,maloai= ? where maao=?";
   		PreparedStatement cmd= kn.cn.prepareStatement(sql);
	   		cmd.setString(1, tenao);
	   	    cmd.setLong(2, gia);
	   	    cmd.setLong(3, soluong);
	   	    cmd.setString(4, anh);
	   	    cmd.setString(5, maloai);
	   	    cmd.setString(6, maao); 
   		return cmd.executeUpdate();
   	}
}
