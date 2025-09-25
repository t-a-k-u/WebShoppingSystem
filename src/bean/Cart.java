package bean;
public class Cart {
    private String name;
    private Integer price;
    private Integer number;
    private Integer total;

    public String getName() {
        return this.name;
    }
    public void setName(String name) {
        this.name = name;
    }

    public Integer getPrice() {
        return this.price;
    }
    public void setPrice(Integer price) {
        this.price = price;
    }

    public Integer getNumber() {
    	return this.number;
    }
    public void setNumber(Integer number) {
    	this.number = number;
    }

    public Integer getTotal() {
        return this.total;
    }
    public void setTotal(Integer total) {
        this.total = total;
    }
}
