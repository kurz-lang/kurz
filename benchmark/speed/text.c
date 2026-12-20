#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
int main(void){ char *data=malloc(300000*32),*end=data; for(int i=1;i<=300000;i++) end+=sprintf(end,"%d,name%d,%d\n",i,i%100,i*7%1000); *--end=0;
 long long total=0,n=0; size_t length=strlen(data); for(char *line=data;line;){ char *next=strchr(line,'\n'); if(next) *next++=0;
 char *a=strchr(line,',')+1,*b=strchr(a,','); *b++=0; total+=atoi(b); for(char *c=a;*c;c++) *c=toupper(*c); if(!strcmp(a+4,"42")) n++; line=next; } printf("%zu %lld %lld\n",length,total,n); }
