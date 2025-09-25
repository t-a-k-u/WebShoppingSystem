package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import bean.Prod;



public class ProdDAO extends DAO {
	public List<Prod> select(String category_id) throws Exception{
		Prod prod = null;
		List<Prod> prodList = new ArrayList<>();
		Connection con = getConnection();
		PreparedStatement st = con.prepareStatement("SELECT ID,NAME,PRICE,STOCK,CORNER_ID FROM PROD WHERE CORNER_ID = ?");
		st.setString(1, category_id);
		ResultSet rs = st.executeQuery();
		while(rs.next()){
			prod = new Prod();
			prod.setId(rs.getString("ID"));
			prod.setName(rs.getString("NAME"));
			prod.setPrice(rs.getInt("PRICE"));
			prod.setStock(rs.getInt("Stock"));
			prod.setCornerId(rs.getString("CORNER_ID"));
			prodList.add(prod);
		}
		st.close();
		con.close();
		return prodList;
	}

	public String corner(String category_id) throws Exception{
		Connection con = getConnection();
		String corner_name = null;
		PreparedStatement st = con.prepareStatement("SELECT NAME FROM CORNER WHERE ID = ?");
		st.setString(1, category_id);
		ResultSet rs = st.executeQuery();
		while(rs.next()){
			corner_name = rs.getString("NAME");
		}
		st.close();
		con.close();
		return corner_name;
	}
}
