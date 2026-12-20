#include <stdio.h>
#include <stdlib.h>
typedef struct Tree { struct Tree *left,*right; } Tree;
static Tree *make(int d){ Tree *t=malloc(sizeof*t); if(d){ t->left=make(d-1); t->right=make(d-1); } else t->left=t->right=NULL; return t; }
static long long count(Tree *t){ return t->left?1+count(t->left)+count(t->right):1; }
static void drop(Tree *t){ if(t->left){ drop(t->left); drop(t->right); } free(t); }
int main(void){ long long n=0; for(int i=0;i<40;i++){ Tree *t=make(15); n+=count(t); drop(t); } printf("%lld\n",n); }
