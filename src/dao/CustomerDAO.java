package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import bean.User;



public class CustomerDAO extends DAO {
	public User login(String id,String password) throws Exception{
		User user = null;
		Connection con = getConnection();
		PreparedStatement st = con.prepareStatement("SELECT ID, PASSWORD, "
				+ "NAME, CARD_COMPANY, CARD_NUMBER, CARD_HOLDER, CARD_EXPIRATION, POSTCODE, ADDRESS, TEL  FROM CUSTOMER WHERE ID = ? AND PASSWORD = ?");
		st.setString(1, id);
		st.setString(2, password);
		ResultSet rs = st.executeQuery();
		while(rs.next()){
			user = new User();
			user.setId(rs.getString("ID"));
			user.setPassword(rs.getString("PASSWORD"));
			user.setName(rs.getString("NAME"));
			user.setCardCompany(rs.getString("CARD_COMPANY"));
			user.setCardNumber(rs.getString("CARD_NUMBER"));
			user.setCardHolder(rs.getString("CARD_HOLDER"));
			user.setCardExpiration(rs.getString("CARD_EXPIRATION"));
			user.setPostcode(rs.getString("POSTCODE"));
			user.setAddress(rs.getString("ADDRESS"));
			user.setTel(rs.getString("TEL"));
		}
		st.close();
		con.close();
		return user;
	}

	public void Insert(String id,String password) throws Exception{
		Connection con = getConnection();

		PreparedStatement st = con.prepareStatement("INSERT INTO CUSTOMER(ID,PASSWORD) VALUES(?,?)");
		st.setString(1, id);
		st.setString(2, password);
		st.executeUpdate();
		st.close();
		con.close();
	}

	public void Update(String id,String password,String name,String card_company,String card_number,String card_holder,String card_expiration,String postcode,String address,String tel) throws Exception{
		Connection con = getConnection();

		PreparedStatement st = con.prepareStatement("UPDATE CUSTOMER SET NAME = ?,CARD_COMPANY = ?,CARD_NUMBER = ?,CARD_HOLDER = ?,CARD_EXPIRATION = ?,POSTCODE = ?,ADDRESS = ?,TEL = ? WHERE ID = ? AND PASSWORD = ?");
		st.setString(1, name);
		st.setString(2, card_company);
		st.setString(3, card_number);
		st.setString(4, card_holder);
		st.setString(5, card_expiration);
		st.setString(6, postcode);
		st.setString(7, address);
		st.setString(8, tel);
		st.setString(9, id);
		st.setString(10, password);
		st.executeUpdate();
		st.close();
		con.close();
	}



//	public boolean check(String id) throws Exception{
//		boolean judge = false;
//		Connection con = getConnection();
//
//		PreparedStatement st = con.prepareStatement("SELECT * FROM VISITOR WHERE ID = ?");
//		st.setString(1, id);
//		ResultSet rs = st.executeQuery();
//		while(rs.next()){
//			judge = true;
//		}
//		st.close();
//		con.close();
//		return judge;
//	}
//
//	public List<Visitor> selectAll() throws Exception{
//		List<Visitor> visitorList = new ArrayList<>();
//		Visitor visitor = null;
//		Connection con = getConnection();
//
//		PreparedStatement st = con.prepareStatement("SELECT * FROM VISITOR");
//		ResultSet rs = st.executeQuery();
//		while(rs.next()){
//			visitor = new Visitor();
//			visitor.setId(rs.getString("ID"));
//			visitor.setPassword(rs.getString("PASSWORD"));
//			visitor.setName(rs.getString("NAME"));
//			visitor.setCompany(rs.getString("COMPANY"));
//			visitor.setDepartment(rs.getString("DEPARTMENT"));
//			visitor.setTel(rs.getString("TEL"));
//			visitor.setEmail(rs.getString("EMAIL"));
//			visitor.setAge(rs.getInt("AGE"));
//			visitorList.add(visitor);
//		}
//		st.close();
//		con.close();
//		return visitorList;
//	}
//
//	public void Update(String id,String password,String name,String company,String department,String tel,String email,Integer age) throws Exception{
//		Connection con = getConnection();
//
//		PreparedStatement st = con.prepareStatement("UPDATE VISITOR SET PASSWORD=?,NAME=?,COMPANY=?,DEPARTMENT=?,TEL=?,EMAIL=?,AGE=? WHERE ID = ?");
//		st.setString(1, password);
//		st.setString(2, name);
//		st.setString(3, company);
//		st.setString(4, department);
//		st.setString(5, tel);
//		st.setString(6, email);
//		st.setInt(7, age);
//		st.setString(8, id);
//		int rs = st.executeUpdate();
//		st.close();
//		con.close();
//	}
//
//	public void Delete(String id) throws Exception{
//		Connection con = getConnection();
//
//		PreparedStatement st = con.prepareStatement("DELETE FROM VISITOR WHERE ID = ?");
//		st.setString(1, id);
//		st.executeUpdate();
//		st.close();
//		con.close();
//	}
}
