#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}

int pick(int value, int mode) {
    if (mode == 0) {
        return value - 8;
    }
    if (mode == 1) {
        return value + 1;
    }
    if (mode == 2) {
        return value * 2;
    }
    if (mode == 3) {
        return value - 3;
    }
    if (mode == 4) {
        return value + 4;
    }
    if (mode == 5) {
        return value - 5;
    }
    if (mode == 6) {
        return value * 6;
    }
    if (mode == 7) {
        return value * 3 + 1;
    }
    return value;
}

int main0() {
    int count = read();
    int i = 0;
    int sum = 0;
    while (i < count) {
        sum = sum + pick(i, 1);
        i = i + 1;
    }
    write(sum);
    return 0;
}
