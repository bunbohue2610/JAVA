package aomodal;

import java.time.format.DateTimeFormatter;
import java.util.ArrayList;



public class aobo {
     aodao adao= new aodao();
     ArrayList<ao> ds;
     
     public ArrayList<ao> getao() throws Exception{
    	 ds= adao.getao();
    	 return ds;
     }
     public ArrayList<ao> Timma(String maloai){
         ArrayList<ao> tam=new ArrayList<ao>();
               for(ao s:ds)
              	   if(s.getMaloai().toLowerCase().trim()	.equals(
              			   maloai.toLowerCase().trim()))
              		   tam.add(s);
      	return tam;
      }
      
      public ArrayList<ao> Tim(String key){
          ArrayList<ao> tam=new ArrayList<ao>();
          for(ao s:ds)
       	   if(s.getTenao().toLowerCase().trim().contains(
       			   key.toLowerCase().trim()))
       		   tam.add(s);
       	return tam;
       }
      public int themao(String maao, String tenao, long gia, long soluong, String anh,
   		   String maloai) throws Exception{
  		return adao.themao(maao, tenao, gia, soluong, anh, maloai);
  	}
  	public int xoaao(String ms) throws Exception {
  		return adao.xoaao(ms);
  	}
  	public ao getao(String ms) throws Exception{
  		return adao.getSach(ms);
  	}
  	public int suaao(String maao, String tenao, long gia, long soluong, String anh,
 		   String maloai) throws Exception{
  		return adao.suaao(maao, tenao, gia, soluong, anh, maloai);
  	}
  	public static void main(String[] args) {
  		aobo sbo = new aobo();
  		try {
  			sbo.suaao("A", "A", 0, 0, "A", "A");
  		} catch (Exception e) {
  			e.printStackTrace();
  		}
  	}
     
}

