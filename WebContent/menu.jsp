<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>I am you</title>
<link rel="stylesheet" href="https://unpkg.com/ress/dist/ress.min.css" />
<link rel="stylesheet" href="static/style.css">
</head>
<body>
    <div id="nav_bar" class="nav_bar nav_bar_out">
        <div class="nav_content">
            <div class="nav_head">
                <!-- <div class="nav_head_img">
                    <img src="../img/nav_head.png" alt="">
                </div> -->
                <div class="nav_head_char">
                    こんにちは、○○さん
                </div>
            </div>
            <div class="nav_main">
                <div class="nav_item">
                    <div class="title">カテゴリー</div>
                    <div class="nav_item_content" id="nav_item_content">
                        <div class="item all"><p>すべてのカテゴリー</p><i class="icon-arrow-right"></i></div>
                        <div class="item 1"><p>果物</p><i class="icon-arrow-right"></i></div>
                        <div class="item 2"><p>野菜</p><i class="icon-arrow-right"></i></div>
                        <div class="item 3"><p>飲み物</p><i class="icon-arrow-right"></i></div>
                        <div class="item 4"><p>ハム・肉類</p><i class="icon-arrow-right"></i></div>
                        <div class="item 5"><p>魚貝類</p><i class="icon-arrow-right"></i></div>
                        <div class="item 6"><p>調味料</p><i class="icon-arrow-right"></i></div>
                        <div class="item 7"><p>惣菜</p><i class="icon-arrow-right"></i></div>
                    </div>
                </div>
            </div>
        </div>
        <div id="nav_close_btn" class="nav_close_btn">
            <i class="icon-close"></i>
        </div>
    </div>
    <div class="header1">
        <div class="logo"><img class="logo_img" src="img/log.png" alt="I am you"></div>
    </div>
    <div class="header2">
        <div id="nav_all_btn" class="nav_all_btn">
            <div class="nav_i">
                <span></span>
                <span></span>
                <span></span>
            </div>
            <span class="nav_char">すべて</span>
        </div>
    </div>
    <div class="content_container">
        <div class="left_content"></div>
        <div class="right_conten">
            <div class="category_title">
                <h1>${ corner_name }</h1>
                <p>ニューリリース・予約商品は こちらでチェック 。予約対象商品はお急ぎ便で 発売日前日・発売日にお届け 。売れ筋ランキングは こちらでチェック 。</p>
            </div>
            <div class="prod_container">
                <div class="title">商品一覧</div>
                <c:if test="${ prodList.size() > 0 }">
                <div class="prod_list" id="prod_list">
                	<c:forEach var="prod" items="${ prodList }">
	                    <div class="prod_item" id="itigo">
	                        <div class="prod_img">
	                            <img src="img/fruite/itigo.jpg" alt="">
	                        </div>
	                        <div class="prod_content">

	                            <div class="price_box">
	                                <span class="en">¥</span>
	                                <span class="price">${ prod.price }</span>
	                            </div>
	                            <div class="prod_name">${ prod.name }</div>
	                            <div class="count_box count_box2" id="${ prod.price }">
	                                <div class="cart_in">カートに入れる</div>
	                            </div>
	                        </div>
	                    </div>
                	</c:forEach>
                </div>
                </c:if>
            </div>
        </div>
    </div>
    <div id="toast">カートに追加しました！</div>
    <script src="static/index.js"></script>
<a href="checkout.jsp">カートを見る</a>
</body>
</html>