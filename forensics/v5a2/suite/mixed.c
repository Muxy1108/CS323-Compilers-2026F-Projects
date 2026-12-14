#include <stdio.h>
#include <stdint.h>
int read(void){int n=0;if(scanf("%d",&n)!=1)return 0;return n;}
int write(int n){printf("%d\n",n);return 0;}
int __spl_pow(int a,int b){int result=1;if(b<0)return 0;while(b){if(b&1)result=(int)((uint32_t)result*(uint32_t)a);a=(int)((uint32_t)a*(uint32_t)a);b>>=1;}return result;}
extern int main0(void);
int main(void){return main0();}

int left[192][192];
int right[192][192];
int product[192][192];

int main0() {
    int n = read();
    int i = 0;
    while (i < n) {
        int j = 0;
        while (j < n) {
            left[i][j] = i * 10 + j;
            j = j + 1;
        }
        i = i + 1;
    }
    i = 0;
    while (i < n) {
        int j = 0;
        while (j < n) {
            right[i][j] = i + j * 2;
            j = j + 1;
        }
        i = i + 1;
    }
    i = 0;
    while (i < n) {
        int j = 0;
        while (j < n) {
            int k = 0;
            int sum = 0;
            while (k < n) {
                sum = sum + left[i][k] * right[k][j];
                k = k + 1;
            }
            product[i][j] = sum;
            j = j + 1;
        }
        i = i + 1;
    }
    write(product[0][1]);
    write(product[n - 1][0]);
    write(product[n - 1][n - 1]);

    i=0; int acc=0;
    while(i<3000000){acc=acc+i*n; i=i+1;}
    write(acc); return 0;
}
