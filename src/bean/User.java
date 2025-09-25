package bean;

import javax.servlet.http.HttpServlet;

public class User extends HttpServlet {
    private String id;
    private String password;
    private String name;
    private String cardCompany;
    private String cardNumber;
    private String cardHolder;
    private String cardExpiration;
    private String postcode;
    private String address;
    private String tel;

	public String getId(){
		return this.id;
	}
	public void setId(String id){
		this.id = id;
	}

	public String getPassword(){
		return this.password;
	}
	public void setPassword(String password){
		this.password = password;
	}

	public String getName(){
		return this.name;
	}
	public void setName(String name){
		this.name = name;
	}

	public String getCardCompany(){
		return this.cardCompany;
	}
	public void setCardCompany(String cardCompany){
		this.cardCompany = cardCompany;
	}

	public String getCardNumber(){
		return this.cardNumber;
	}
	public void setCardNumber(String cardNumber){
		this.cardNumber = cardNumber;
	}

	public String getCardHolder(){
		return this.cardHolder;
	}
	public void setCardHolder(String cardHolder){
		this.cardHolder = cardHolder;
	}

	public String getCardExpiration(){
		return this.cardExpiration;
	}
	public void setCardExpiration(String cardExpiration){
		this.cardExpiration = cardExpiration;
	}

	public String getPostcode(){
		return this.postcode;
	}
	public void setPostcode(String postcode){
		this.postcode = postcode;
	}

	public String getAddress(){
		return this.address;
	}
	public void setAddress(String address){
		this.address = address;
	}

	public String getTel(){
		return this.tel;
	}
	public void setTel(String tel){
		this.tel = tel;
	}

}
