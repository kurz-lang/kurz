#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
static int cmp(const void*a,const void*b){ int64_t x=*(int64_t*)a,y=*(int64_t*)b; return (x>y)-(x<y); }
int main(void){ int64_t x=42,*a=malloc(8000000); for(int i=0;i<1000000;i++){ x=(x*1103515245+12345)%2147483648LL; a[i]=x; } qsort(a,1000000,8,cmp); printf("%lld %lld %lld\n",(long long)a[0],(long long)a[500000],(long long)a[999999]); }
