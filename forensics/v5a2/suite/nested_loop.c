#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}

int data[16][32];

int main0() {
    int rounds = read();
    int width = read();
    int seed = read();
    int i = 0;
    while (i < 16) {
        int j = 0;
        while (j < 32) {
            data[i][j] = seed + i + j * 3;
            j = j + 1;
        }
        i = i + 1;
    }

    int outer = 0;
    int sum = 0;
    while (outer < rounds) {
        int row = outer % 16;
        int other = (row + 3) % 16;
        int inner = 0;
        while (inner < width) {
            int row3 = data[row][inner];
            int row7 = data[other][inner];
            sum = sum + row3 + row7 + row3;
            inner = inner + 1;
        }
        outer = outer + 1;
    }
    write(sum);
    write(data[3][0]);
    write(data[7][31]);
    return 0;
}
