public class Student {
    // Student attributes
    private String name;
    private int id;
    private int age;
    private String major;
    private double gpa;

    // Constructor
    public Student(String name, int id, int age, String major, double gpa) {
        this.name = name;
        this.id = id;
        this.age = age;
        this.major = major;
        this.gpa = gpa;
    }

    // Getter methods
    public String getName() {
        return name;
    }

    public int getId() {
        return id;
    }

    public int getAge() {
        return age;
    }

    public String getMajor() {
        return major;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter methods
    public void setName(String name) {
        this.name = name;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        this.gpa = gpa;
    }

    // Method to check if student is eligible for honors
    public boolean isEligibleForHonors() {
        return gpa >= 3.5;
    }

    // Method to check if student is a senior (age >= 21)
    public boolean isSenior() {
        return age >= 21;
    }

    // Method to display student information
    public void displayInfo() {
        System.out.println("Student Information:");
        System.out.println("Name: " + name);
        System.out.println("ID: " + id);
        System.out.println("Age: " + age);
        System.out.println("Major: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("Honors Eligible: " + isEligibleForHonors());
        System.out.println("Senior Status: " + isSenior());
    }

    // Method to update GPA
    public void updateGPA(double newGPA) {
        if (newGPA >= 0.0 && newGPA <= 4.0) {
            this.gpa = newGPA;
            System.out.println("GPA updated successfully to: " + newGPA);
        } else {
            System.out.println("Invalid GPA value. GPA must be between 0.0 and 4.0");
        }
    }

    // Main method for testing
    public static void main(String[] args) {
        // Create a student object
        Student student1 = new Student("John Doe", 12345, 20, "Computer Science", 3.7);

        // Display student information
        student1.displayInfo();

        System.out.println("\n--- Testing methods ---");

        // Test honors eligibility
        if (student1.isEligibleForHonors()) {
            System.out.println(student1.getName() + " is eligible for honors.");
        } else {
            System.out.println(student1.getName() + " is not eligible for honors.");
        }

        // Update GPA
        student1.updateGPA(3.9);

        // Display updated information
        System.out.println("\nUpdated information:");
        student1.displayInfo();
    }
}