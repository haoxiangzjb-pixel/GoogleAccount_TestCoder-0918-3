import java.util.ArrayList;
import java.util.List;

public class StudentManager {
    private List<Student> students;

    public StudentManager() {
        students = new ArrayList<>();
    }

    public void addStudent(Student student) {
        students.add(student);
    }

    public void displayAllStudents() {
        System.out.println("All Students:");
        for (int i = 0; i < students.size(); i++) {
            System.out.println("Student #" + (i + 1) + ":");
            students.get(i).displayInfo();
            System.out.println();
        }
    }

    public List<Student> getHonorStudents() {
        List<Student> honorStudents = new ArrayList<>();
        for (Student student : students) {
            if (student.isEligibleForHonors()) {
                honorStudents.add(student);
            }
        }
        return honorStudents;
    }

    public static void main(String[] args) {
        // Create a student manager
        StudentManager manager = new StudentManager();

        // Create several student objects
        Student student1 = new Student("Alice Johnson", 1001, 19, "Mathematics", 3.8);
        Student student2 = new Student("Bob Smith", 1002, 20, "Physics", 3.2);
        Student student3 = new Student("Carol Davis", 1003, 21, "Chemistry", 3.9);
        Student student4 = new Student("David Wilson", 1004, 18, "Biology", 2.9);

        // Add students to the manager
        manager.addStudent(student1);
        manager.addStudent(student2);
        manager.addStudent(student3);
        manager.addStudent(student4);

        // Display all students
        manager.displayAllStudents();

        // Display only honor students
        System.out.println("Honor Students:");
        List<Student> honorStudents = manager.getHonorStudents();
        for (Student student : honorStudents) {
            System.out.println(student.getName() + " (GPA: " + student.getGpa() + ")");
        }
    }
}