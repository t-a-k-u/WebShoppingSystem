<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
<style>
	#toast {
	  visibility: hidden;
	  min-width: 200px;
	  margin-left: -100px;
	  background-color: #333;
	  color: #fff;
	  text-align: center;
	  border-radius: 5px;
	  padding: 10px;
	  position: fixed;
	  z-index: 1;
	  left: 50%;
	  bottom: 30px;
	  font-size: 17px;
	  opacity: 0;
	  transition: opacity 0.5s, visibility 0.5s;
	}

	#toast.show {
	  visibility: visible;
	  opacity: 1;
	}
</style>
</head>
<body>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
  <h1>${ corner_name }</h1>
  <table>
    <tr>
      <th>商品名</th>
      <th>価格</th>
      <th>数量</th>
      <th>注文</th>
    </tr>
    <c:forEach var="prod" items="${ prodList }">
      <tr>
        <td>${ prod.name }</td>
        <td>${ prod.price }円</td>
        <td>
            <input type="number" id="prod_${ prod.id }" min="1" value="1" style="width:60px;">
        </td>
        <td>
            <button onclick="addToCart('${ prod.id}','${ prod.name }','${ prod.price }')">
            	カートに入れる
            </button>
        </td>
      </tr>
    </c:forEach>
  </table>
  <a href="menu.jsp">戻る</a>
  <div id="toast">カートに追加しました！</div>

<script>
	function addToCart(prod_id,prod_name,prod_price){
		const number = document.getElementById("prod_"+prod_id).value;
		fetch("Cart.action",{
			method: "POST",
			headers: {
				"Content-Type":"application/x-www-form-urlencoded"
			},
			body: new URLSearchParams({
				prod_id: prod_id,
				prod_name: prod_name,
				prod_price: prod_price,
				number: number
			})
		})
		.then(res => res.json())
		.then(data => {
			if (data.success) {
				//showToast("「"+ prod_name + "」をカートに追加しました")
			} else {
				//showToast("追加に失敗しました");
			}
		})
		.catch(err => {
			console.error(err);
			showToast("通信エラーが発生しました");
		});
	}
	function showToast(msg) {
		const toast = document.getElementById("toast");
		toast.innerText = msg;
		toast.className = "show";
		setTimeout(() => { toast.className = toast.className.replace("show", ""); }, 3000);
	}
</script>
</body>
</html>