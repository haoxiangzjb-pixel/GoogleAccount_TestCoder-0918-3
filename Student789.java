public class Student789 {
    // 学生信息字段
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public Student789(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }

    // 获取学生姓名
    public String getName() {
        return name;
    }

    // 设置学生姓名
    public void setName(String name) {
        this.name = name;
    }

    // 获取学生年龄
    public int getAge() {
        return age;
    }

    // 设置学生年龄
    public void setAge(int age) {
        this.age = age;
    }

    // 获取学生ID
    public String getStudentId() {
        return studentId;
    }

    // 设置学生ID
    public void setStudentId(String studentId) {
        this.studentId = studentId;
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
        this.gpa = gpa;
    }

    // 显示学生信息
    public void displayInfo() {
        System.out.println("学生姓名: " + name);
        System.out.println("学生年龄: " + age);
        System.out.println("学生ID: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
    }

    // 判断学生是否优秀（GPA >= 3.5）
    public boolean isExcellent() {
        return gpa >= 3.5;
    }

    // 主方法，用于测试
    public static void main(String[] args) {
        // 创建一个学生对象
        Student789 student = new Student789("张三", 20, "S001", "计算机科学", 3.8);
        
        // 显示学生信息
        student.displayInfo();
        
        // 判断学生是否优秀
        if (student.isExcellent()) {
            System.out.println(student.getName() + "是一名优秀学生。");
        } else {
            System.out.println(student.getName() + "还有进步空间。");
        }
    }
}