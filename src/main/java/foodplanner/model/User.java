package foodplanner.model;

public class User {
    private int id;
    private String name;
    private int age;
    private String gender;
    private String address;
    private String mobile;
    private String email;
    private String password;

    // Default constructor
    public User() {}

    // Constructor with name, email, password (for quick registration/login)
    public User(String name, String email, String password) {
        this.name = name;
        this.email = email;
        this.password = password;
    }

    // Constructor without ID (used for registration)
    public User(String name, int age, String gender, String address, String mobile, String email, String password) {
        this.name = name;
        this.age = age;
        this.gender = gender;
        this.address = address;
        this.mobile = mobile;
        this.email = email;
        this.password = password;
    }

    // Full constructor with ID
    public User(int id, String name, int age, String gender, String address, 
                String mobile, String email, String password) {
        this.id = id;
        this.name = name;
        this.age = age;
        this.gender = gender;
        this.address = address;
        this.mobile = mobile;
        this.email = email;
        this.password = password;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }

    public int getAge() {
        return age;
    }
    public void setAge(int age) {
        this.age = age;
    }

    public String getGender() {
        return gender;
    }
    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getAddress() {
        return address;
    }
    public void setAddress(String address) {
        this.address = address;
    }

    public String getMobile() {
        return mobile;
    }
    public void setMobile(String mobile) {
        this.mobile = mobile;
    }

    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }
    public void setPassword(String password) {
        this.password = password;
    }
}
