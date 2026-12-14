import ctypes
expr='x'
for i in range(13):expr=f'({expr}*3+{i+1})'
print('int leaf(int x){return '+expr+';} int main0(){int n=read();int i=0;int s=0;while(i<n){s=s+leaf(i);i=i+1;}write(s);return 0;}')
