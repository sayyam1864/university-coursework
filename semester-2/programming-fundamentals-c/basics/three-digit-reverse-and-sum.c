#include<stdio.h>
int main(){
    int firstD,secondD,n;  

    do
    {
    printf("Enter Your Value: ");
    scanf("%d",&n);
    
    } while (n<=99 || n>999);
    
    
    printf("Your Enterd Value is :%d",n);
    
    firstD = n/100;
    int LAstD = n%10;
    secondD = n/10%10;
    
    printf("\nReverse order is :%d%d%d",LAstD,secondD,firstD);
    printf("\nsum is : %d",LAstD+secondD+firstD);
    return 0;
}