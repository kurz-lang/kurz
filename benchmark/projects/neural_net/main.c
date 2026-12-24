// A small neural network that learns whether a point lies inside a ring
#include <stdio.h>
#include <string.h>

enum { INPUTS = 4, HIDDEN = 16, LAYERS = 3, TRAINING = 500, TESTS = 200 };
static const double RATE = 0.02;

typedef struct {
    int inputs, outputs;
    double weights[HIDDEN][HIDDEN], biases[HIDDEN];
} Layer;

typedef struct {
    double values[INPUTS], wanted;
} Point;

static Layer layers[LAYERS];
static double steps[LAYERS + 1][HIDDEN]; // the values that go into each layer, and the answer at the end

// A random number from -1 to 1
static double next_random(void) {
    static long long state = 2026;
    state = state * 16807 % 2147483647;
    return state / 1073741823.5 - 1;
}

static void make_layer(Layer *layer, int inputs, int outputs) {
    layer->inputs = inputs;
    layer->outputs = outputs;
    for (int o = 0; o < outputs; o++) {
        for (int i = 0; i < inputs; i++) layer->weights[o][i] = next_random() * 0.5;
    }
}

static void layer_forward(const Layer *layer, const double *values, double *result) {
    for (int o = 0; o < layer->outputs; o++) {
        double total = layer->biases[o];
        for (int i = 0; i < layer->inputs; i++) total += layer->weights[o][i] * values[i];
        result[o] = total;
    }
}

// Changes the weights and puts the error of each input in back
static void layer_learn(Layer *layer, const double *values, const double *errors, double *back) {
    memset(back, 0, HIDDEN * sizeof *back);
    for (int o = 0; o < layer->outputs; o++) {
        if (errors[o] == 0) continue;
        double *weights = layer->weights[o], change = RATE * errors[o];
        for (int i = 0; i < layer->inputs; i++) {
            back[i] += weights[i] * errors[o];
            weights[i] -= change * values[i];
        }
        layer->biases[o] -= change;
    }
}

// Fills steps and gives the answer
static double answer(const double *values) {
    memcpy(steps[0], values, INPUTS * sizeof *values);
    for (int i = 0; i < LAYERS; i++) {
        layer_forward(&layers[i], steps[i], steps[i + 1]);
        for (int k = 0; i < LAYERS - 1 && k < layers[i].outputs; k++) {
            if (steps[i + 1][k] < 0) steps[i + 1][k] = 0;
        }
    }
    return steps[LAYERS][0];
}

static double learn(const Point *point) {
    double difference = answer(point->values) - point->wanted, errors[HIDDEN] = {difference}, back[HIDDEN];
    for (int i = LAYERS - 1; i >= 0; i--) {
        layer_learn(&layers[i], steps[i], errors, back);
        for (int k = 0; k < HIDDEN; k++) errors[k] = k < layers[i].inputs && steps[i][k] > 0 ? back[k] : 0;
    }
    return difference * difference;
}

static void make_points(Point *points, int many) {
    for (int i = 0; i < many; i++) {
        double x = next_random(), y = next_random(), far = x * x + y * y;
        points[i] = (Point){{x, y, x * x, y * y}, 0.2 < far && far < 0.8 ? 1 : -1};
    }
}

static int count_right(const Point *points, int many) {
    int count = 0;
    for (int i = 0; i < many; i++) count += (answer(points[i].values) > 0) == (points[i].wanted > 0);
    return count;
}

int main(void) {
    static Point training[TRAINING], tests[TESTS];
    make_points(training, TRAINING);
    make_points(tests, TESTS);
    make_layer(&layers[0], INPUTS, HIDDEN);
    make_layer(&layers[1], HIDDEN, HIDDEN);
    make_layer(&layers[2], HIDDEN, 1);
    printf("before: %d of %d right\n", count_right(tests, TESTS), TESTS);
    for (int epoch = 1; epoch <= 12; epoch++) {
        double loss = 0;
        for (int i = 0; i < TRAINING; i++) loss += learn(&training[i]);
        printf("epoch %2d: loss %.4f, %d of %d right\n", epoch, loss / TRAINING, count_right(tests, TESTS), TESTS);
    }
    for (int row = -6; row <= 6; row++) {
        for (int column = -12; column <= 12; column++) {
            double x = column / 12.0, y = row / 6.0;
            putchar(answer((double[]){x, y, x * x, y * y}) > 0 ? '#' : '.');
        }
        putchar('\n');
    }
    return 0;
}
