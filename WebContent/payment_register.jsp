<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>ユーザ情報</title>
</head>
<body>
	<form action="PaymentRegister.action" method="POST">
		<input type="hidden" value="${ sessionScope.user.id }" id="id" name="id">
		<input type="hidden" value="${ sessionScope.user.password }" id="password" name="password">
	    <table>
	        <tr>
	            <th>ユーザID</th>
	            <td><input type="text" value="${ sessionScope.user.id }" id="id" name="id" disabled></td>
	        </tr>
	        <tr>
	            <th>パスワード</th>
	            <td><input type="text" value="${ sessionScope.user.password }" id="password" name="password" disabled></td>
	        </tr>
	        <tr>
	            <th>名前</th>
	            <td><input type="text" value="${ sessionScope.user.name }" id="name" name="name" required></td>
	        </tr>
	        <tr>
	            <th>カード会社</th>
	            <td>
	            	<div>
					  <label><input type="radio" name="card_company" value="Visa" id="visa"> Visa</label>
					  <label><input type="radio" name="card_company" value="MasterCard" id="master"> MasterCard</label>
					  <label><input type="radio" name="card_company" value="Amex" id="amex"> American Express</label>
					  <label><input type="radio" name="card_company" value="JCB" id="jcb"> JCB</label>
					</div>
	                <select id="card_company" name="card_company" required>
	                  <option value="">-- 選択してください --</option>
	                  <option value="visa">VISA</option>
	                  <option value="master">MasterCard</option>
	                  <option value="jcb">JCB</option>
	                </select>
	            </td>
	        </tr>
	        <tr>
	            <th>カード番号</th>
	            <td><input type="text" id="cardNumber" name="cardNumber"
	       			placeholder="例: 1234 5678 9012 3456" maxlength="19"  oninput = "formatNumber(this)" required>
				</td>
	        </tr>
	        <tr>
	            <th>カード名義</th>
	            <td><input type="text" id="cardHolder" name="cardHolder"
				       placeholder="例: TARO YAMADA" required>
				</td>
	        </tr>
	        <tr>
	            <th>カード期限</th>
	            <td><input type="text" id="cardExpiration" name="cardExpiration"
				       placeholder="MM/YY" maxlength="5">
				</td>
	        </tr>
	        <tr>
	            <th>送付先郵便番号</th>
	            <td><input type="text" value="${ sessionScope.user.postcode }" id="postcode" name="postcode" placeholder="例:1234567" required></td>
	        </tr>
	        <tr>
	            <th>送付先住所</th>
	            <td><input type="text" value="${ sessionScope.user.address }" id="address" name="address" required></td>
	        </tr>
	        <tr>
	            <th>TEL</th>
	            <td><input type="text" value="${ sessionScope.user.tel }" id="tel" name="tel" required></td>
	        </tr>
	    </table>
	    <input type="submit" value="登録">
	</form>
	<a href="checkout.jsp">戻る</a>

<script>
function formatNumber(input) {
	// 空白をなくす
	let value = input.value.split(" ").join("");

	let formatted = "";
	for(let i=0;i < value.length;i++){
		if(i > 0 && i % 4 == 0){
			formatted += " ";
		}
		formatted += value[i];
	}
	input.value = formatted;
}

</script>
</body>
</html>
