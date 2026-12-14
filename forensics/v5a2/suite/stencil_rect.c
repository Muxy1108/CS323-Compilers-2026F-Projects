#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}


int a[132][134];int b[132][134];int c[132][134];
int main0(){int t=read();int m=read();int n=read();int r=0;int s=0;
while(r<t){int i=1;
while(i<m){int j=1;while(j<n){
int v=a[i-1][j]+a[i][j-1]+a[i][j+1]+a[i+1][j]+r;
b[j][i]=v; c[i][j]=b[j][i]*3;
if((i+j)%3==0){a[i][j]=c[i][j]-r;}else{a[i][j]=v+s;}
s=s+c[i][j];j=j+1;}i=i+1;}r=r+1;}
write(s);write(a[m-1][n-1]);return 0;}
