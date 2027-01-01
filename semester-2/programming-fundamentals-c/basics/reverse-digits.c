#include<stdio.h>
int main()
{
    int N;
    scanf("%d",&N);
    while(N!=0){
        int R=N%10;
        printf("%d",R);
        N=N/10;
    }
}
