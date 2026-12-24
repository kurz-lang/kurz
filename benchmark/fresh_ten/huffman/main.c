#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { LENGTH = 1000000 };

typedef struct Node {
    int count, order;
    char letter;
    struct Node *left, *right;
} Node;

Node *new_node(int count, int order, char letter, Node *left, Node *right) {
    Node *node = malloc(sizeof(Node));
    *node = (Node){count, order, letter, left, right};
    return node;
}

char *make_text(void) {
    int seed = 42;
    char *text = malloc(LENGTH + 1);
    for (int i = 0; i < LENGTH; i++) {
        seed = (seed * 3877 + 29573) % 139968;
        int a = seed % 26;
        seed = (seed * 3877 + 29573) % 139968;
        int b = seed % 26;
        text[i] = 'a' + (a < b ? a : b);
    }
    text[LENGTH] = '\0';
    return text;
}

Node *take_smallest(Node **nodes, int *size) {
    int best = 0;
    for (int i = 1; i < *size; i++) {
        Node *a = nodes[i], *b = nodes[best];
        if (a->count < b->count || (a->count == b->count && a->order < b->order)) best = i;
    }
    Node *found = nodes[best];
    nodes[best] = nodes[--*size];
    return found;
}

Node *build_tree(const int *counts) {
    Node *nodes[26];
    int size = 0;
    for (int i = 0; i < 26; i++) {
        if (counts[i] > 0) {
            nodes[size] = new_node(counts[i], size, 'a' + i, NULL, NULL);
            size++;
        }
    }
    int order = size;
    while (size > 1) {
        Node *left = take_smallest(nodes, &size);
        Node *right = take_smallest(nodes, &size);
        nodes[size++] = new_node(left->count + right->count, order++, 0, left, right);
    }
    return nodes[0];
}

void fill_codes(const Node *node, char *code, int depth, char codes[26][27]) {
    if (node->letter) {
        code[depth] = '\0';
        strcpy(codes[node->letter - 'a'], code);
    } else {
        code[depth] = '0';
        fill_codes(node->left, code, depth + 1, codes);
        code[depth] = '1';
        fill_codes(node->right, code, depth + 1, codes);
    }
}

char *encode(const char *text, char codes[26][27], const int *counts) {
    size_t size = 0;
    for (int i = 0; i < 26; i++) size += counts[i] * strlen(codes[i]);
    char *bits = malloc(size + 1);
    char *end = bits;
    for (; *text; text++) {
        for (const char *p = codes[*text - 'a']; *p; p++) *end++ = *p;
    }
    *end = '\0';
    return bits;
}

char *decode(const char *bits, const Node *root) {
    char *text = malloc(LENGTH + 1);
    size_t size = 0;
    const Node *node = root;
    for (; *bits; bits++) {
        node = *bits == '0' ? node->left : node->right;
        if (node->letter) {
            text[size++] = node->letter;
            node = root;
        }
    }
    text[size] = '\0';
    return text;
}

int main(void) {
    char *text = make_text();
    int counts[26] = {0};
    for (char *p = text; *p; p++) counts[*p - 'a']++;
    Node *root = build_tree(counts);
    char codes[26][27] = {0};
    char code[27];
    fill_codes(root, code, 0, codes);
    char *bits = encode(text, codes, counts);
    for (int i = 0; i < 26; i++) {
        if (counts[i] > 0) printf("%c %d %s\n", 'a' + i, counts[i], codes[i]);
    }
    printf("bits %zu\n", strlen(bits));
    printf("same %s\n", strcmp(decode(bits, root), text) == 0 ? "yes" : "no");
}
