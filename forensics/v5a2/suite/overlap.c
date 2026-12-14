#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}


int a[4097]; int b[4097];
int transform(int x[4096], int y[4096], int n){
 int i=0; while(i<n){y[i]=x[i]*3+1; i=i+1;} return 0;}
int main0(){int rounds=read(); int n=read(); int r=0;
 while(r<rounds){transform(a,&a[1],n);r=r+1;}
 write(a[n]);write(a[n-1]);write(b[n-1]);return 0;}