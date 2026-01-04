package dangkimodal;

public class dkbo {
	dkdao d= new dkdao();
    public int them(String hoten,String diachi, String sodt, String email, String tendn, String pass) throws Exception{  	
    	return d.them(hoten, diachi, sodt, email, tendn, pass);
    
    }   
}
