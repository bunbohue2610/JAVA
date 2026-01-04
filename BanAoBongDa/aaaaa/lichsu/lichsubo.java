package lichsu;

import java.util.ArrayList;

public class lichsubo {
	lichsudao lsdao= new lichsudao();
	public ArrayList<lichsumodal> getLichsu(long l) throws Exception{
	    return lsdao.getLichsu(l);
	}
}
