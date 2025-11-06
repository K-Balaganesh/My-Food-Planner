package foodplanner.model;

public class Plan {
    private int id;
    private int userId;
    private String planDay;

    // Default constructor (important for frameworks like Hibernate/JDBC)
    public Plan() {
    }

    // Parameterized constructor (like your User class)
    public Plan(int id, int userId, String planDay) {
        this.id = id;
        this.userId = userId;
        this.planDay = planDay;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public int getUserId() {
        return userId;
    }
    public void setUserId(int userId) {
        this.userId = userId;
    }
    public String getPlanDay() {
        return planDay;
    }
    public void setPlanDay(String planDay) {
        this.planDay = planDay;
    }
}
