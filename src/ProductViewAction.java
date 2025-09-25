

import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import bean.Prod;
import dao.ProdDAO;
import tool.Action;


public class ProductViewAction extends Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		// TODO 自動生成されたメソッド・スタブ
		String category_id = request.getParameter("category_id");
		List<Prod> prodList = new ArrayList<>();
		ProdDAO dao = new ProdDAO();
		prodList = dao.select(category_id);
		String corner_name = dao.corner(category_id);
		request.setAttribute("prodList", prodList);
		request.setAttribute("corner_name", corner_name);
		System.out.println(corner_name);

		return "prod_view.jsp";
	}

}
