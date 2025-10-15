import java.util.ArrayList;
import java.util.List;

public class Student {
    // 学生属性
    private String studentId;
    private String name;
    private int age;
    private String major;
    private double gpa;
    private List<String> courses;

    // 构造函数
    public Student(String studentId, String name, int age, String major) {
        this.studentId = studentId;
        this.name = name;
        this.age = age;
        this.major = major;
        this.gpa = 0.0;
        this.courses = new ArrayList<>();
    }

    // 获取学生ID
    public String getStudentId() {
        return studentId;
    }

    // 设置学生ID
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    // 获取姓名
    public String getName() {
        return name;
    }

    // 设置姓名
    public void setName(String name) {
        this.name = name;
    }

    // 获取年龄
    public int getAge() {
        return age;
    }

    // 设置年龄
    public void setAge(int age) {
        this.age = age;
    }

    // 获取专业
    public String getMajor() {
        return major;
    }

    // 设置专业
    public void setMajor(String major) {
        this.major = major;
    }

    // 获取GPA
    public double getGpa() {
        return gpa;
    }

    // 设置GPA
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        } else {
            System.out.println("GPA must be between 0.0 and 4.0");
        }
    }

    // 添加课程
    public void addCourse(String course) {
        if (!courses.contains(course)) {
            courses.add(course);
            System.out.println("Course " + course + " added for student " + name);
        } else {
            System.out.println("Course " + course + " already exists for student " + name);
        }
    }

    // 移除课程
    public void removeCourse(String course) {
        if (courses.contains(course)) {
            courses.remove(course);
            System.out.println("Course " + course + " removed for student " + name);
        } else {
            System.out.println("Course " + course + " does not exist for student " + name);
        }
    }

    // 获取课程列表
    public List<String> getCourses() {
        return new ArrayList<>(courses); // 返回副本以保护内部数据
    }

    // 获取课程数量
    public int getCourseCount() {
        return courses.size();
    }

    // 显示学生信息
    public void displayInfo() {
        System.out.println("=== Student Information ===");
        System.out.println("ID: " + studentId);
        System.out.println("Name: " + name);
        System.out.println("Age: " + age);
        System.out.println("Major: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("Courses: " + courses);
        System.out.println("===========================");
    }

    // 计算学术等级
    public String getAcademicLevel() {
        if (gpa >= 3.5) {
            return "Excellent";
        } else if (gpa >= 3.0) {
            return "Good";
        } else if (gpa >= 2.5) {
            return "Average";
        } else if (gpa >= 2.0) {
            return "Below Average";
        } else {
            return "Poor";
        }
    }

    // 检查是否为优秀学生
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
                "studentId='" + studentId + '\'' +
                ", name='" + name + '\'' +
                ", age=" + age +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                ", courses=" + courses +
                '}';
    }

    // 重写equals方法
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Student student = (Student) obj;
        return studentId.equals(student.studentId);
    }

    // 重写hashCode方法
    @Override
    public int hashCode() {
        return studentId.hashCode();
    }
}