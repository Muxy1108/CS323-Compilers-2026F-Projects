#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}


int out[4];
int recur(int n,int s){if(n<=0){return s;}return recur(n-1,s*3+n);}
int choose(int n,int c){if(n%3==0){out[1]=out[1]+1;return n+c+out[1];}
return n-c;}
int chain(int n,int c){return choose(n,c)+recur(n%11,c);}
int main0(){int n=read();int c=read();int i=0;int s=0;
while(i<n){int u=chain(i,c); int v=chain(i,7); s=s+u+v;i=i+1;}write(s);write(out[1]);return 0;}
