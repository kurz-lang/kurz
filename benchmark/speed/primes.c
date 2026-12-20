#include <stdio.h>
#include <stdint.h>
static int is_prime(int64_t n){ if(n<2) return 0; for(int64_t d=2;d*d<=n;d++) if(n%d==0) return 0; return 1; }
int main(void){ int64_t c=0; for(int64_t n=1;n<1500000;n++) c+=is_prime(n); printf("%lld\n",(long long)c); }
