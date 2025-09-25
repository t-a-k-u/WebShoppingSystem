class NavBar {
    constructor() {
        this.navElm = document.getElementById('nav_bar');
    }
    init() {
        const navBtnElm = document.getElementById('nav_all_btn');
        const CloseBtnElm = document.getElementById('nav_close_btn');
        navBtnElm.addEventListener('click', () => {
            if (this.navElm.classList.contains('nav_bar_out')) {
                this.fadeIn();
            }
        })
        CloseBtnElm.addEventListener('click', () => {
            if (this.navElm.classList.contains('nav_bar_in')) {
                this.fadeOut();
            }
        })
    }
    fadeIn() {
        this.navElm.classList.remove('nav_bar_out');
        this.navElm.classList.add('nav_bar_in');
    }
    fadeOut() {
        this.navElm.classList.remove('nav_bar_in');
        this.navElm.classList.add('nav_bar_out');
    }
}

class CartIn {
    constructor(elm) {
        this.name = elm.querySelector('.prod_name').innerText;
        this.id = elm.id;
        this.price = elm.querySelector('.price').innerText;
        this.countBoxElm = elm.querySelector('.count_box');
        this.count = 0;
        console.log(this.name);
        console.log(this.id);
        console.log(this.price);
    }
    init() {
        this.countBoxElm.addEventListener('click',() => {
            if (this.count === 0) {
                this.count = 1;
                this.form();
                this.cortIn();
            }
        },{once:true})
    }
    cortIn() {
        const html = `
        <div class="minus"><i class="icon-minus"></i></div>
        <span class="count_num">1</span>
        <div class="plus"><i class="icon-plus"></i></div>
        `

        this.countBoxElm.classList.remove('count_box2');
        this.countBoxElm.innerHTML = html;
        this.countBoxElm.style.backgroundColor = '#FAFAFA';

        this.plusElm = this.countBoxElm.querySelector(".plus");
        this.minusElm = this.countBoxElm.querySelector(".minus");
        this.numElm = this.countBoxElm.querySelector(".count_num");
        const plus = () => {
            this.count = this.count + 1;
            this.numElm.innerHTML = this.count;
            this.form();
        }
        const minus = () => {
            if (this.count > 1) {
                this.count = this.count - 1;
                this.numElm.innerHTML = this.count;
                this.form();
            } else {
                this.count = 1;
                this.numElm.innerHTML = this.count;
                // const html = `<div class="cart_in">カートに入れる</div>`;
                // this.countBoxElm.innerHTML = html;
                // this.countBoxElm.classList.add('count_box2');
                // this.countBoxElm.style.backgroundColor = '#ffd500';
            }
        }
        this.plusElm.addEventListener('click', plus)
        this.minusElm.addEventListener('click', minus)
    }
    form() {
        fetch("Cart.action",{
			method: "POST",
			headers: {
				"Content-Type":"application/x-www-form-urlencoded"
			},
			body: new URLSearchParams({
				prod_id: this.id,
				prod_name: this.name,
				prod_price: this.price,
				number: this.count
			})
		})
		.then(res => res.json())
		.then(data => {
			if (data.success) {
				showToast("「"+ this.name + "」をカートに追加しました")
			} else {
				showToast("追加に失敗しました");
			}
		})
		.catch(err => {
			console.error(err);
			showToast("通信エラーが発生しました");
		});
    }
}

class NavSelect {
    constructor() {
        this.navItemElm = document.getElementById('nav_item_content');
        console.log(this.navItemElm);
    }
    init() {
        const items = this.navItemElm.getElementsByClassName('item');
        for (let i = 0; i < items.length; i++) {
            items[i].addEventListener('click', () => {
                console.log(items[i]);
                this.form(items[i].classList[1]);
            })
        }
    }
    form(value) {
        var form = document.createElement('form');
        var request = document.createElement('input');

        form.method = 'POST';
        form.action = 'ProductView.action';

        request.type = 'hidden';
        request.name = 'category_id';
        request.value = value;

        form.appendChild(request);
        document.body.appendChild(form);

        form.submit();
    }
}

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
				console.log('i');
			} else {
				//showToast("追加に失敗しました");
			}
		})
		.catch(err => {
			console.error(err);
			//showToast("通信エラーが発生しました");
		});
	}
	function showToast(msg) {
		const toast = document.getElementById("toast");
		toast.innerText = msg;
		toast.className = "show";
		setTimeout(() => { toast.className = toast.className.replace("show", ""); }, 3000);
	}

new NavBar().init();
new NavSelect().init();
const prodItems = document.getElementsByClassName("prod_item");
for (let i = 0; i < prodItems.length; i++) {
    new CartIn(prodItems[i]).init();
}