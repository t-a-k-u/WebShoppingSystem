

import java.util.ArrayList;
import java.util.List;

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

		List<Cart> cart = (List<Cart>) session.getAttribute("cart");
		Integer total = (Integer) session.getAttribute("total");
		if(cart == null) {
			cart = new ArrayList<>();
			session.setAttribute("cart", cart);
		}

		if(total == null){
			total = 0;
		}

		String prod_name = request.getParameter("prod_name");
		Integer prod_price = Integer.parseInt(request.getParameter("prod_price"));
		Integer prod_number = Integer.parseInt(request.getParameter("number"));
		Integer prod_total = prod_price * prod_number;

		total = total + prod_total;

		Cart bean = new Cart();
		bean.setName(prod_name);
		bean.setPrice(prod_price);
		bean.setNumber(prod_number);
		bean.setTotal(prod_total);



		cart.add(bean);
		session.setAttribute("total", total);

		response.setContentType("application/json; charset=UTF-8");
		response.getWriter().write("{\"success\":true}");

		return null;
	}
}
