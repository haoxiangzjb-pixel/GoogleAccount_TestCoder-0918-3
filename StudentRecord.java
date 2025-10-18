public class StudentRecord {
    // 私有属性
    private String name;
    private int age;
    private String studentId;
    private double gpa;
    private String major;

    // 无参构造函数
    public StudentRecord() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.gpa = 0.0;
        this.major = "";
    }

    // 有参构造函数
    public StudentRecord(String name, int age, String studentId, double gpa, String major) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.gpa = gpa;
        this.major = major;
    }

    // Getter方法
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public double getGpa() {
        return gpa;
    }

    public String getMajor() {
        return major;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }

    public void setMajor(String major) {
        this.major = major;
    }

    // 方法：显示学生信息
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("GPA: " + gpa);
        System.out.println("专业: " + major);
    }

    // 方法：判断学生是否为优秀学生（GPA >= 3.5）
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    // 方法：判断学生是否及格（GPA >= 2.0）
    public boolean isPassing() {
        return gpa >= 2.0;
    }

    // 方法：获取学生等级
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A+";
        } else if (gpa >= 3.3) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B+";
        } else if (gpa >= 2.7) {
            return "B";
        } else if (gpa >= 2.3) {
            return "C+";
        } else if (gpa >= 2.0) {
            return "C";
        } else {
            return "F";
        }
    }

    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", gpa=" + gpa +
                ", major='" + major + '\'' +
                '}';
    }

    // 重写equals方法
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        
        StudentRecord student = (StudentRecord) obj;
        
        return studentId != null ? studentId.equals(student.studentId) : student.studentId == null;
    }

    // 重写hashCode方法
    @Override
    public int hashCode() {
        return studentId != null ? studentId.hashCode() : 0;
    }

    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        StudentRecord student1 = new StudentRecord("张三", 20, "2023001", 3.8, "计算机科学");
        StudentRecord student2 = new StudentRecord();

        // 设置学生2的信息
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2023002");
        student2.setGpa(3.2);
        student2.setMajor("数学");

        // 显示学生信息
        student1.displayInfo();
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());
        System.out.println("学生等级: " + student1.getGradeLevel());
        System.out.println();

        student2.displayInfo();
        System.out.println("是否为优秀学生: " + student2.isExcellentStudent());
        System.out.println("学生等级: " + student2.getGradeLevel());
        System.out.println();

        // 测试toString方法
        System.out.println("使用toString方法:");
        System.out.println(student1.toString());
        System.out.println(student2.toString());
    }
}