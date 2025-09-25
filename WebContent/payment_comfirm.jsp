<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>ユーザ情報</title>
</head>
<body>
	<form action="PaymentComplete.action" method="POST">
		<h2>送付先・支払方法確認</h2>
	    <table>
	        <tr>
	            <th>名前</th>
	            <td>${ sessionScope.user.name }</td>
	        </tr>
	        <tr>
	            <th>カード会社</th>
	            <td>${ sessionScope.user.cardCompany }</td>
	        </tr>
	        <tr>
	            <th>カード番号</th>
	            <td>${ sessionScope.user.cardNumber }</td>
	        </tr>
	        <tr>
	            <th>カード名義</th>
	            <td>${ sessionScope.user.cardHolder }</td>
	        </tr>
	        <tr>
	            <th>カード期限</th>
	            <td>${ sessionScope.user.cardExpiration }</td>
	        </tr>
	        <tr>
	            <th>送付先郵便番号</th>
	            <td>${ sessionScope.user.postcode }</td>
	        </tr>
	        <tr>
	            <th>送付先住所</th>
	            <td>${ sessionScope.user.address }</td>
	        </tr>
	        <tr>
	            <th>TEL</th>
	            <td>${ sessionScope.user.tel }</td>
	        </tr>
	    </table>
	    <input type="submit" value="購入">
	</form>
	<a href="checkout.jsp">戻る</a>
</body>
</html>
