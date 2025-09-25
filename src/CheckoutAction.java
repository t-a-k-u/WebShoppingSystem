

import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import bean.Cart;
import tool.Action;

public class CheckoutAction extends Action {
	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		// TODO 自動生成されたメソッド・スタブ
		HttpSession session = request.getSession(true);
		Map<String,Cart> cartMap = (Map<String,Cart>) session.getAttribute("cart");
		Integer total = 0;
		boolean judge = true;
		System.out.println(cartMap);
		if(cartMap != null  && !cartMap.isEmpty()){
			judge = false;
			for(Cart item : cartMap.values()){
				total += item.getTotal();
			}
			session.setAttribute("total", total);
			session.setAttribute("judge", judge);
		}
		session.setAttribute("judge", judge);

		return "checkout.jsp";
	}

}
