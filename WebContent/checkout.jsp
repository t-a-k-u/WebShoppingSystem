<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:choose>
	<c:when test="${ sessionScope.judge }">
		<p>カートに何も入っていません</p>
	</c:when>
	<c:otherwise>
		<c:forEach var="item" items="${sessionScope.cart.values()}">
		    <p>${item.name} : ${item.number}点 (${item.total}円)</p>
		</c:forEach>

		<p>合計金額 : ${ sessionScope.total }円</p>
		<a href="Payment.action">清算</a>
	</c:otherwise>
</c:choose>
<a href="menu.jsp">戻る</a>
</body>
</html>