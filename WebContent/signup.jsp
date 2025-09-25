<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>新規登録</title>
<style>
body {
    font-family: Arial, sans-serif;
    background-color: #f3f3f3;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.signup-container {
    background-color: white;
    padding: 40px 50px;
    border-radius: 5px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    width: 400px;
    text-align: center;
}

.signup-container h2 {
    color: #111;
    margin-bottom: 20px;
    font-size: 28px;
}

input[type="text"], input[type="password"] {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    border: 1px solid #ccc;
    border-radius: 3px;
    font-size: 16px;
    box-sizing: border-box;
}

input[type="submit"] {
    background-color: #ffce12;
    border: 1px solid #a88734;
    color: #111;
    padding: 12px;
    width: 100%;
    border-radius: 3px;
    font-size: 16px;
    cursor: pointer;
    border-radius: 100px;
}

input[type="submit"]:hover {
    background-color: #ddb347;
}

a {
    display: block;
    margin-top: 15px;
    color: #0073bb;
    text-decoration: none;
}

a:hover {
    text-decoration: underline;
}
</style>
</head>
<body>
<div class="signup-container">
    <h2>新規登録</h2>
    <form action="Signup.action" method="POST">
        <input type="text" name="id" placeholder="ユーザーID" maxlength="20" required><br>
        <input type="password" name="password" placeholder="パスワード" maxlength="30" required><br>
        <input type="submit" value="確定">
    </form>
    <a href="login.jsp">ログイン画面に戻る</a>
</div>
</body>
</html>
