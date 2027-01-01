#include<stdio.h>
    int main(){

        int a,sum=0,result;
        printf("Enter value for a: ");
        scanf("%d",&a);

        for(int i=1; i<=16; i+=3){
            int result = i*a;
            sum = sum + result;
            if(i==1 || i==4 || i==7 || i==10 || i==13){
            printf("%d*%d + ",i,a);
            }
            else printf("%d*%d = ",i,a);
        }printf("%d\n",sum);
        return 0;
    }