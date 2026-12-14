#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}


int a[12300]; int b[4096]; int c[4096]; int d[4096]; int cube[4][8][4096];
int main0(){
 int rounds=read(); int n=read(); int i=0; int r=0;
 int s=0; int t=1; int u=2; int v=3;
 while(i<4096){a[i]=i; b[i]=n-i; c[i]=i+1; d[i]=n+i; i=i+1;}
 while(r<rounds){i=1; while(i<n){s=s+a[i]+b[i]; t=t+c[i]*a[i]; u=u+b[i]*i; v=v+d[i]+r; i=i+1;}  r=r+1;}
 write(s+t+u+v); write(a[n-1]); return 0;
}