#include<stdio.h>
int checkarmstrong(int n)
{
    //For three digit numbers
    if(n>99 && n<999){
    int firstD = n / 100;
    int secondlastD = (n/10) % 10;
    int lastD = n % 10;
    if((firstD * firstD * firstD) + (secondlastD * secondlastD *secondlastD) + (lastD * lastD * lastD)== n){
        printf("\nIt is an ArmStrong number!");
    } else printf("\nIt is not an ArmStrong number!");
    }
    //For four digit numbers

    if(n>999 && n< 9999){
     int first = n /1000;
     int seconddigit = (n /100) % 10;
     int secondlast = (n / 10) % 10;
     int last= n %10;
     
     if((first * first * first * first) + (seconddigit * seconddigit *seconddigit * seconddigit) +(secondlast*secondlast * secondlast * secondlast) + (last * last * last * last)== n){
          printf("\nIt is an ArmStrong number!");
    } else printf("\nIt is not an ArmStrong number!");
    }
   
    return 0;
}
int main()
{
    int n;
    printf("Enter a three digit number : ");
    scanf("%d",&n);
    checkarmstrong(n);
}