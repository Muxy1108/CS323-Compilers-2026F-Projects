#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}

int matrix[4][6];

int stride(int count) {
    int i = 0;
    int sum = 0;
    while (i < count) {
        sum = sum + matrix[1][i];
        i = i + 2;
    }
    return sum;
}

int affine_offset(int count) {
    int i = 0;
    int sum = 0;
    while (i < count) {
        sum = sum + matrix[2][i + 1];
        i = i + 1;
    }
    return sum;
}

int main0() {
    int rounds = read();
    int seed = read();
    int row = 0;
    while (row < 4) {
        int column = 0;
        while (column < 6) {
            matrix[row][column] = 0;
            column = column + 1;
        }
        row = row + 1;
    }

    row = 0;
    while (row < rounds) {
        int target = row % 4;
        int column = 5;
        while (column >= 0) {
            matrix[target][column] = matrix[target][column] + seed + column;
            column = column - 1;
        }
        row = row + 1;
    }

    int sum = 0;
    row = 0;
    while (row < 4) {
        int column = 0;
        while (column < 6) {
            sum = sum + matrix[row][column];
            column = column + 1;
        }
        row = row + 1;
    }
    write(sum);
    write(matrix[0][0]);
    write(matrix[3][5]);
    write(stride(6));
    write(affine_offset(3));
    return 0;
}
