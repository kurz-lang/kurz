class Main {
    public static void main(String[] args) {
        double[] readings = {18, 18.5, 19.5, 21, 22.5, 22, 21, 19, 18, 17};
        boolean heating = false;
        for (int i = 0; i < readings.length; i++) {
            double sum = 0;
            int start = Math.max(0, i - 2);
            for (int j = start; j <= i; j++) sum += readings[j];
            double average = sum / (i - start + 1);
            if (average < 19) heating = true;
            if (average > 21) heating = false;
            System.out.printf("%.2f %s%n", average, heating ? "on" : "off");
        }
    }
}
