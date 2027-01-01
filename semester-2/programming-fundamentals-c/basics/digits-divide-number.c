#include<stdio.h>
 int main(){

    int num,Total_digits,count=0,digit=0;
    printf("Enter a number: ");
    scanf("%d",&num);

    int Num = num;
    while (num>0)
    {
        digit=num%10;
        Total_digits++;
        if(Num%digit==0){
            count++;
    }
    num=num/10;
 }
    if(Total_digits==count){
        printf("All Digits of Number are not dividing the Number");
    } else printf("All Digits of Number are dividing the Number");
 }