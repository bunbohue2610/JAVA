package loaimodal;

import java.util.ArrayList;

public class loaibo {
     loaidao ldao= new loaidao();
     public ArrayList<loai> getloai() throws Exception{
    	 return ldao.getloai();
     }
     public int themLoai(String ml,String tl) throws Exception{	
 		return ldao.ThemLoai(ml, tl);
 	}
 	public int xoaLoai(String ml) throws Exception{
 		return ldao.XoaLoai(ml);
 	}
 	public loai getLoai(String ml) throws Exception{
 		return ldao.getLoai(ml);
 	}
 	public int suaLoai(String ml, String tl) throws Exception{
 		return ldao.suaLoai(ml, tl);
 	}
 	public static void main(String[] args) throws Exception{
 		loaibo lbo= new loaibo();
 		System.out.println(lbo.getLoai("Dat").getMaloai());
 	
 	}
}
