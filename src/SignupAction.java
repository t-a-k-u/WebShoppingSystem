

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.CustomerDAO;
import tool.Action;


public class SignupAction extends Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		String id = request.getParameter("id");
		String password = request.getParameter("password");

		CustomerDAO dao = new CustomerDAO();

		dao.Insert(id, password);

		return "login.jsp";
	}
}
