<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
</head>
<body>
<form action="ProductView.action" method="POST">
    <button type="submit" name="category_id" value="1">果物</button>
    <button type="submit" name="category_id" value="2">野菜</button>
    <button type="submit" name="category_id" value="3">飲み物</button>
    <button type="submit" name="category_id" value="4">ハム・肉類</button>
    <button type="submit" name="category_id" value="5">魚介類</button>
    <button type="submit" name="category_id" value="6">調味料</button>
    <button type="submit" name="category_id" value="7">惣菜</button>
</form>
<a href="Checkout.action">カートを見る</a>
<a href="Logout.action">ログアウト</a>

</body>
</html>