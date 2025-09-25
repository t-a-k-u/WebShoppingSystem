<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h2>新規登録画面</h2>
	<form action="Signup.action" method="POST">
		ユーザーid : <input type="text" name="id" placeholder = "id" maxlength=20 required><br>
		パスワード : <input type="password" name="password" placeholder = "パスワード" maxlength=30 required><br>
		<input type="submit" value="確定">
	</form>
	<a href = "login.jsp">戻る</a>
</body>
</html>