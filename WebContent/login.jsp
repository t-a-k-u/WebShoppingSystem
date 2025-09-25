<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ログイン</title>
<style>
body {
    font-family: Arial, sans-serif;
    background-color: #f3f3f3;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.login-container {
    background-color: white;
    padding: 40px 50px;
    border-radius: 5px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    width: 350px;
    text-align: center;
}

.login-container h1 {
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

button, input[type="submit"] {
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

button:hover, input[type="submit"]:hover {
    background-color: #ddb347;
}

.error-message {
    color: red;
    margin-bottom: 15px;
    font-size: 14px;
}
</style>
</head>
<body>
<div class="login-container">
    <h1>ログイン</h1>
    <div class="error-message">
      <%= request.getAttribute("errorMessage") != null ? request.getAttribute("errorMessage") : "" %>
    </div>
    <form action="Login.action" method="POST">
        <input type="text" name="id" placeholder="id"><br>
        <input type="password" name="password" placeholder="パスワード"><br>
        <input type="submit" value="ログイン">
    </form>
</body>
</html>
