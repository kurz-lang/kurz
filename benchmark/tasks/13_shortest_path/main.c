#include <limits.h>
#include <stdio.h>

#define NODES 4

static void shortest(const int graph[NODES][NODES], int start, int distances[NODES]) {
    int done[NODES] = {0};
    for (int i = 0; i < NODES; i++) distances[i] = INT_MAX;
    distances[start] = 0;
    for (int round = 0; round < NODES; round++) {
        int node = -1;
        for (int i = 0; i < NODES; i++)
            if (!done[i] && distances[i] != INT_MAX && (node < 0 || distances[i] < distances[node])) node = i;
        if (node < 0) return;
        done[node] = 1;
        for (int i = 0; i < NODES; i++)
            if (graph[node][i] && distances[node] + graph[node][i] < distances[i])
                distances[i] = distances[node] + graph[node][i];
    }
}

int main(void) {
    const int graph[NODES][NODES] = {{0, 4, 1, 0}, {0, 0, 0, 5}, {0, 2, 0, 8}, {0}};
    int distances[NODES];
    shortest(graph, 0, distances);
    for (int i = 0; i < NODES; i++)
        if (distances[i] != INT_MAX) printf("%c %d\n", 'A' + i, distances[i]);
}
