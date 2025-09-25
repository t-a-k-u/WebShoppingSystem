

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import bean.User;
import dao.CustomerDAO;
import tool.Action;

public class LoginAction extends Action {
	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		// TODO 自動生成されたメソッド・スタブ
		HttpSession session = request.getSession();

		String id = request.getParameter("id");
		String password = request.getParameter("password");
		CustomerDAO dao = new CustomerDAO();
		User user = null;
		try {
			user = dao.login(id, password);
		}catch(Exception e) {
			return "error.jsp";
		}
		if (user == null) {
			return "signup.jsp";
		}else{
			session.setAttribute("user", user);
		}
		return "menu.jsp";
	}
}
