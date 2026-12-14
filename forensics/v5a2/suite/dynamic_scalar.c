#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}


int main0(){int n=read();int seed=read();int i=0;int j=3;int s=seed;
while(i<n){if(i%5<2){s=s+j*seed;}else{s=s-j+seed;} i=i+1;j=j+3;}
write(s);write(j);return 0;}
