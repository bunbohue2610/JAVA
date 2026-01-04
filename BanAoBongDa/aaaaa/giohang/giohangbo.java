package giohang;

import java.util.ArrayList;



public class giohangbo {
         public ArrayList<hang> ds= new ArrayList<hang>();
         public void Them(String maao, String tenao, Long gia, Long soluong, String anh) {
         	for(hang h:ds)
         		  if(h.getMaao().equals(maao)) {
         			  h.setSoluong(h.getSoluong()+soluong);
         			  return;
         		  }
         	ds.add(new hang(maao, tenao, gia, soluong, anh));
         }
         
         public void xoa(String maao) {
         	for(hang h:ds)
       		  if(h.getMaao().equals(maao)) {
       		      ds.remove(h); 
       		      break;
       		  }
         }
         
         public long Tong() {
         	long s=0;
         	for(hang h: ds)
         		s=s+h.getThanhtien();
         	return s;
         }
         
         
}
