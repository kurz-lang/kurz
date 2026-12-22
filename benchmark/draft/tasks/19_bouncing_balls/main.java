import java.util.*;

class Main {
    static final double WIDTH = 100, HEIGHT = 50;

    static class Ball {
        double x, y, dx, dy;

        Ball(double x, double y, double dx, double dy) {
            this.x = x;
            this.y = y;
            this.dx = dx;
            this.dy = dy;
        }

        void move(double time) {
            x += dx * time;
            y += dy * time;
            if (x < 0 || x > WIDTH) {
                x = Math.min(Math.max(x, 0), WIDTH);
                dx = -dx;
            }
            if (y < 0 || y > HEIGHT) {
                y = Math.min(Math.max(y, 0), HEIGHT);
                dy = -dy;
            }
        }
    }

    public static void main(String[] args) {
        var balls = List.of(new Ball(10, 10, 30, 20), new Ball(90, 40, -25, 15));
        for (int i = 0; i < 100; i++) for (var ball : balls) ball.move(0.1);
        for (var ball : balls) System.out.printf("%.2f %.2f%n", ball.x, ball.y);
    }
}
