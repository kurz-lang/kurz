#include <stdio.h>
#include <stdlib.h>
#define S 300
static double **make(int k){ double **r=malloc(S*sizeof*r); for(int i=0;i<S;i++){ r[i]=malloc(S*sizeof**r); for(int j=0;j<S;j++) r[i][j]=(i*j+k)%10; } return r; }
int main(void){ double **a=make(1),**b=make(2),t=0; for(int i=0;i<S;i++)for(int j=0;j<S;j++){double s=0;for(int k=0;k<S;k++)s+=a[i][k]*b[k][j];t+=s;} printf("%.1f\n",t); }
