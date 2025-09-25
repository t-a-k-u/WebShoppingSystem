

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import bean.User;
import tool.Action;

public class PaymentAction extends Action {
	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		// TODO 自動生成されたメソッド・スタブ
		HttpSession session =  request.getSession(true);
		User user = (User) session.getAttribute("user");
		System.out.println(user.getId());
		if(user.getCardNumber() == null & user.getCardExpiration() == null){
			return "payment_register.jsp";
		}else if(user.getAddress() == null){
			return "payment_register.jsp";
		}


		return "payment_comfirm.jsp";
	}

}
