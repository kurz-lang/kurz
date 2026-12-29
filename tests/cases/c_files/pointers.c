#include <stdint.h>
#include <stdlib.h>
void twice(int32_t *p, int64_t n){for(int64_t i=0;i<n;i++)p[i]*=2;}
uint8_t *make(void){uint8_t *p=malloc(3);p[0]=1;p[1]=2;p[2]=255;return p;}
