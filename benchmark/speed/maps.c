#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef struct { char *key; int64_t count; uint64_t hash; } Slot;
static Slot *slots; static size_t size=1024, used;
static uint64_t hash(const char *s){ uint64_t h=14695981039346656037u; for(;*s;s++) h=(h^(unsigned char)*s)*1099511628211u; h^=h>>32; return h; }
static Slot *find(Slot *t,size_t n,const char *k,uint64_t h){ size_t i=h&(n-1); while(t[i].key&&(t[i].hash!=h||strcmp(t[i].key,k))) i=(i+1)&(n-1); return t+i; }
static void add(const char *k){ uint64_t h=hash(k); Slot *s=find(slots,size,k,h); if(s->key){ s->count++; return; }
 *s=(Slot){strdup(k),1,h}; if(++used*2>size){ Slot *n=calloc(size*2,sizeof*n); for(size_t i=0;i<size;i++) if(slots[i].key) *find(n,size*2,slots[i].key,slots[i].hash)=slots[i]; free(slots); slots=n; size*=2; } }
int main(void){ slots=calloc(size,sizeof*slots); int64_t x=42; char k[32]; for(int i=0;i<2000000;i++){ x=(x*1103515245+12345)%2147483648LL; snprintf(k,32,"word%lld",(long long)(x/1000%50000)); add(k); }
 int64_t b=0; for(size_t i=0;i<size;i++) if(slots[i].count>b) b=slots[i].count; printf("%zu %lld\n",used,(long long)b); }
