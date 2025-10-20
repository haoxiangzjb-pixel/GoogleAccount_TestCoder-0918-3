import java.io.FileWriter;
import java.io.IOException;

// 定义表示坐标点的类（模拟Scala的case class功能）
class Point {
    private final double x;
    private final double y;
    
    // 构造函数
    public Point(double x, double y) {
        this.x = x;
        this.y = y;
    }
    
    // Getter方法
    public double getX() {
        return x;
    }
    
    public double getY() {
        return y;
    }
    
    // 重写toString方法，类似Scala case class的默认行为
    @Override
    public String toString() {
        return String.format("Point(%f, %f)", x, y);
    }
    
    // 模拟Scala case class的copy方法
    public Point copy(double newX, double newY) {
        return new Point(newX, newY);
    }
    
    // 重写equals方法
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Point point = (Point) obj;
        return Double.compare(point.x, x) == 0 && Double.compare(point.y, y) == 0;
    }
    
    // 重写hashCode方法
    @Override
    public int hashCode() {
        return java.util.Objects.hash(x, y);
    }
}

public class PointApp {
    public static void main(String[] args) {
        // 创建一个示例坐标点
        Point point = new Point(3.5, 4.2);
        System.out.println("创建的坐标点: " + point);
        
        // 生成随机文件名（使用时间戳+随机数确保唯一性）
        String randomFileName = "point_" + System.currentTimeMillis() + "_" + 
                               Math.abs(java.util.UUID.randomUUID().hashCode()) + ".txt";
        
        // 将坐标点信息保存到文件
        try (FileWriter writer = new FileWriter(randomFileName)) {
            writer.write(point.toString());
            System.out.println("坐标点已保存到文件: " + randomFileName);
        } catch (IOException e) {
            System.err.println("保存文件时出错: " + e.getMessage());
        }
    }
}