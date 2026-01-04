package lichsu;

import java.util.Date;

public class lichsumodal {
	private String tenao;
	private long soluongMua;
	private long gia;
	private long thanhtien;
	private Date ngaymua;
	private boolean damua;
	public lichsumodal() {
		super();
	}
	public lichsumodal(String tenao, long soluongMua, long gia, long thanhtien, Date ngaymua, boolean damua) {
		super();
		this.tenao = tenao;
		this.soluongMua = soluongMua;
		this.gia = gia;
		this.thanhtien = thanhtien;
		this.ngaymua = ngaymua;
		this.damua = damua;
	}
	public String getTenao() {
		return tenao;
	}
	public void setTenao(String tenao) {
		this.tenao = tenao;
	}
	public long getSoluongMua() {
		return soluongMua;
	}
	public void setSoluongMua(long soluongMua) {
		this.soluongMua = soluongMua;
	}
	public long getGia() {
		return gia;
	}
	public void setGia(long gia) {
		this.gia = gia;
	}
	public long getThanhtien() {
		return thanhtien;
	}
	public void setThanhtien(long thanhtien) {
		this.thanhtien = thanhtien;
	}
	public Date getNgaymua() {
		return ngaymua;
	}
	public void setNgaymua(Date ngaymua) {
		this.ngaymua = ngaymua;
	}
	public boolean isDamua() {
		return damua;
	}
	public void setDamua(boolean damua) {
		this.damua = damua;
	}
	
} 
