package foodplanner.model;

public class PlanItem {
    private int id;
    private int planId;
    private int productId;
    private int quantity;
    private double price;
    private String day; // ✅ Added field

    public PlanItem() {}

    public PlanItem(int id, int planId, int productId, int quantity, double price, String day) {
        this.id = id;
        this.planId = planId;
        this.productId = productId;
        this.quantity = quantity;
        this.price = price;
        this.day = day;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getPlanId() { return planId; }
    public void setPlanId(int planId) { this.planId = planId; }

    public int getProductId() { return productId; }
    public void setProductId(int productId) { this.productId = productId; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    // ✅ New getter/setter for day
    public String getDay() { return day; }
    public void setDay(String day) { this.day = day; }
}
