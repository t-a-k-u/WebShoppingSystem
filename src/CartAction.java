

import java.util.HashMap;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import bean.Cart;
import tool.Action;


public class CartAction extends Action {
	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		// TODO 自動生成されたメソッド・スタブ
		HttpSession session = request.getSession(true);

		Map<String,Cart> cart = (Map<String,Cart>) session.getAttribute("cart");
		if(cart == null) {
			cart = new HashMap<>();
			session.setAttribute("cart", cart);
		}

		String prod_id = request.getParameter("prod_id");
		String prod_name = request.getParameter("prod_name");
		Integer prod_price = Integer.parseInt(request.getParameter("prod_price"));
		Integer prod_number = Integer.parseInt(request.getParameter("number"));
		Integer prod_total = prod_price * prod_number;

		Cart bean = new Cart();
		Cart value = cart.get(prod_id);
		if(value != null){
			Integer price = value.getPrice();
			Integer new_total = price * prod_number;
			value.setNumber(prod_number);
			value.setTotal(new_total);
			cart.put(prod_id, value);
		} else {
			bean.setName(prod_name);
			bean.setPrice(prod_price);
			bean.setNumber(prod_number);
			bean.setTotal(prod_total);
			cart.put(prod_id, bean);
		}



		response.setContentType("application/json; charset=UTF-8");
		response.getWriter().write("{\"success\":true}");

		return null;
	}
}
