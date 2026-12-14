#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}


struct P {int x;int y;};
struct P a[512]; struct P b[512];
int g[513];
struct P pair(int x,int y){struct P p;p.x=x;p.y=y;return p;}
int mutate(int v[512],int i,int value){v[i]=value;return value;}
int worker(int x[512],int y[512],int n,int t){int i=0;int s=0;
while(i<n){int j=(i*13)%511;int k=(j+7)%511; x[j]=i+t;
if(i%2==0){x[k]=i-t;}else{x[k]=i+t*2;} y[k]=x[j]+x[k];
s=s+x[j]+y[k];mutate(x,j,s);s=s+x[j];i=i+1;}return s;}
int main0(){int n=read();int mode=read();int s=0;int i=0;
while(i<n){int j=i%511;a[j]=pair(i,i+1);b[j]=pair(a[j].x,i*3);
s=s+b[j].x+a[j].y;i=i+1;}
if(mode==0){s=s+worker(g,g,n,s);}else{s=s+worker(g,&g[1],n,s);}
write(s);write(g[0]);write(g[511]);return 0;}
