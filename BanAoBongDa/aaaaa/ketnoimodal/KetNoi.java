package ketnoimodal;

import java.sql.Connection;
import java.sql.DriverManager;

public class KetNoi {
	public Connection cn;
	   public void ketnoi() throws Exception{
		   Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
			cn = DriverManager.getConnection("jdbc:sqlserver://LAPCUADUC:1433;databaseName=RealMadrid; user=sa; password=123");
		   System.out.println("Da ket noi xong");
	   }
}
