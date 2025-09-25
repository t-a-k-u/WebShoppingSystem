package bean;
public class Prod {
    private String id;
    private String name;
    private Integer price;
    private Integer stock;
    private String corner_id;

    public String getId() {
        return this.id;
    }
    public void setId(String id) {
        this.id = id;
    }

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

    public Integer getStock() {
        return this.stock;
    }
    public void setStock(Integer stock) {
        this.stock = stock;
    }

    public String getCornerId() {
        return this.corner_id;
    }
    public void setCornerId(String corner_id) {
        this.corner_id = corner_id;
    }
}
