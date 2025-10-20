public class TestStudent {
    public static void main(String[] args) {
        // 创建一个学生对象
        RandomStudent_d78e2f09 student1 = new RandomStudent_d78e2f09("张三", 20, "2021001", "计算机科学", 3.8);
        
        // 显示学生信息
        student1.displayInfo();
        
        // 测试学生等级
        System.out.println("学生等级: " + student1.getGradeLevel());
        
        // 测试是否为优秀学生
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());
        
        // 使用setter方法修改信息
        student1.setGpa(3.9);
        System.out.println("修改后的GPA: " + student1.getGpa());
        System.out.println("修改后是否为优秀学生: " + student1.isExcellentStudent());
        
        // 测试toString方法
        System.out.println("学生对象信息: " + student1.toString());
    }
}