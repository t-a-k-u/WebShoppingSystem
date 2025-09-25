

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import bean.User;
import dao.CustomerDAO;
import tool.Action;

public class PaymentRegisterAction extends Action {
	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		// TODO 自動生成されたメソッド・スタブ
		String id = request.getParameter("id");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String card_company = request.getParameter("card_company");
        String card_number = request.getParameter("cardNumber");
        String card_holder = request.getParameter("cardHolder");
        String card_expiration = request.getParameter("cardExpiration");
        String postcode = request.getParameter("postcode");
        String address = request.getParameter("address");
        String tel = request.getParameter("tel");

        CustomerDAO dao = new CustomerDAO();
        try{
        	dao.Update(id, password, name, card_company, card_number, card_holder, card_expiration, postcode, address, tel);
        } catch(Exception e){
        	return "error.jsp";
        }

        User user = new User();
        user.setName(name);
        user.setCardCompany(card_company);
        user.setCardNumber(card_number);
        user.setCardHolder(card_holder);
        user.setCardExpiration(card_expiration);
        user.setPostcode(postcode);
        user.setAddress(address);
        user.setTel(tel);

        request.getSession().setAttribute("user", user);
		return "payment_comfirm.jsp";
	}

}
