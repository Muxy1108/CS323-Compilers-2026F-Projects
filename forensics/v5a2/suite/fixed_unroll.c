#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}

int matrix[2][4];

int main0() {
    int rounds = read();
    int seed = read();
    int cycle = 0;
    int total = 0;
    while (cycle < rounds) {
        int row = cycle % 2;
        int column = 0;
        while (column < 4) {
            matrix[row][column] = seed + cycle + column;
            total = total + matrix[row][column];
            column = column + 1;
        }
        cycle = cycle + 1;
    }
    write(total);
    write(matrix[0][0]);
    write(matrix[1][3]);
    return 0;
}
