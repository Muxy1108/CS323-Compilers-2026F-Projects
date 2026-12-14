#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}


struct Cell {int a;int b;int c;};struct Cell cells[8192];int state[8192];
int touch(int x,int y){if(x%7>2){return x*3+y;}return x-y*2;}
int main0(){int rounds=read();int n=read();int step=read();int r=0;int s=0;
while(r<rounds){int i=n-1;while(i>=0){
int a=touch(i,r);int b=touch(s,i);
cells[i].a=cells[i].a+a;cells[i].b=b;
if(i%4==0){cells[i].c=state[i]+cells[i].a;}else{cells[i].c=b-a;}
state[i]=cells[i].c; s=s+state[i];i=i-step;}r=r+1;}
write(s);write(cells[n-1].a);return 0;}
