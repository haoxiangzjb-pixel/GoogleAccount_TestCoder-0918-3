import java.io.PrintWriter;
import java.util.UUID;

public class PointExample {
    public static void main(String[] args) {
        // 创建一个坐标点实例
        Point point = new Point(3.5, 4.2);

        // 生成随机文件名
        String randomFileName = "point_" + UUID.randomUUID().toString().substring(0, 8) + ".txt";

        try {
            // 将坐标点信息保存到文件中
            PrintWriter writer = new PrintWriter(randomFileName);
            writer.write(point.toString());
            writer.close();

            System.out.println("坐标点已保存到文件: " + randomFileName);
            System.out.println("坐标点信息: " + point);
        } catch (Exception e) {
            System.err.println("保存文件时出错: " + e.getMessage());
        }
    }
}