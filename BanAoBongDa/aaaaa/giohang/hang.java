package giohang;

public class hang {
	private String maao;
    private String tenao;
    private Long gia;
    private Long soluong;
    private String anh;
    private Long thanhtien;
	public hang() {
		super();
	}
	public hang(String maao, String tenao, Long gia, Long soluong, String anh) {
		super();
		this.maao = maao;
		this.tenao = tenao;
		this.gia = gia;
		this.soluong = soluong;
		this.anh = anh;
		this.thanhtien = gia*soluong;
	}
	public String getMaao() {
		return maao;
	}
	public void setMaao(String maao) {
		this.maao = maao;
	}
	public String getTenao() {
		return tenao;
	}
	public void setTenao(String tenao) {
		this.tenao = tenao;
	}
	public Long getGia() {
		return gia;
	}
	public void setGia(Long gia) {
		this.gia = gia;
	}
	public Long getSoluong() {
		return soluong;
	}
	public void setSoluong(Long soluong) {
		this.soluong = soluong;
	}
	public String getAnh() {
		return anh;
	}
	public void setAnh(String anh) {
		this.anh = anh;
	}
	public Long getThanhtien() {
		return gia*soluong;
	}
	public void setThanhtien(Long thanhtien) {
		this.thanhtien = thanhtien;
	}
	
}
