// 模拟Scala样例类的Java类，表示坐标点
class Point {
    private final double x;
    private final double y;

    public Point(double x, double y) {
        this.x = x;
        this.y = y;
    }

    public double getX() {
        return x;
    }

    public double getY() {
        return y;
    }

    @Override
    public String toString() {
        return "Point(" + x + ", " + y + ")";
    }

    // 模拟Scala样例类的copy方法
    public Point copy(double newX, double newY) {
        return new Point(newX, newY);
    }
}