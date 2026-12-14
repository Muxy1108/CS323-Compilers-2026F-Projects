#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}


int a[32][32][96];int b[32][32][96];
int main0(){int reps=read();int m=read();int n=read();int p=read();
int r=0;int s=0;
while(r<reps){int i=0;
while(i<m){int j=0;while(j<n && j<=i){int k=p-1;
while(k>=0){a[i][j][k]=a[i][j][k]+i+j+k+r;
b[j][i][k]=a[i][j][k]*3;
s=s+b[j][i][k]; k=k-2;}j=j+1;}i=i+1;}r=r+1;}
write(s);write(a[0][0][p-1]);return 0;}
