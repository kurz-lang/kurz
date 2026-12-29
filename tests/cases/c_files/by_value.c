#include <stdint.h>
typedef struct { float x, y; } Point;
typedef struct { double a, b, c; int64_t n; } Large;
typedef struct { int32_t left; Point at; } Mixed;
Point moved(Point p, float by) { p.x += by; p.y -= by; return p; }
Large grown(Large l, int32_t times) { l.a *= times; l.c = l.a + l.b; l.n++; return l; }
int32_t sum_of(Mixed m) { return m.left + (int32_t)(m.at.x + m.at.y); }
