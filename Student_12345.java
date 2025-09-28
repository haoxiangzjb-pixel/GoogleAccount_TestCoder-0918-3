public class Student_12345 {
    private String name;
    private int age;
    private String studentId;

    public Student_12345(String name, int age, String studentId) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
    }

    // Getter methods
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    // Setter methods
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) { // Simple validation
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    // A method to display student information
    public void displayInfo() {
        System.out.println("Student Name: " + this.name);
        System.out.println("Student Age: " + this.age);
        System.out.println("Student ID: " + this.studentId);
    }

    public static void main(String[] args) {
        Student_12345 student1 = new Student_12345("Alice", 20, "S001");
        student1.displayInfo();
    }
}