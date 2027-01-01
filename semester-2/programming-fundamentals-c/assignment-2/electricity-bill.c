#include<stdio.h>
void output(int a, int b, int c)
{
    printf("\nThe Bill number is : %d",a);
    printf("\nThe new Meter number is : %d",b);
    printf("\nThe units consumed are : %d",c);
    return;
}

int checkmeterNbill(int a, int b)
{
    if((a%2==0 && b%2==0) || (a%2!=0 && b%2!=0)){
        return 1;
    }
    else return 0;
}

void cngmtrnbr(int *a)
{
    int secondlast; 
    secondlast = ( *a / 10) % 10;
    *a = (secondlast * 1000) + *a;
    return;
}

float calTbill(int *a)
{
    float Total_Bill = 0;
    if(*a<=100){
        Total_Bill = *a * 23.75;
    }
    else if(*a>100 && *a <= 200){
        Total_Bill = *a * 41.25;
    }
    else Total_Bill = *a * 51.75;
    return Total_Bill;
}

void decunits(int *r)
{
    int dec;
    printf("Enter the extra value decrease: ");
    scanf("%d",&dec);
    *r = *r - dec;
    return;
}

void incunits(int *p)
{
    int etr;
    printf("Enter the extra value to increase: ");
    scanf("%d",&etr);
    *p = etr + *p;
    return;
}

void input(int *a,int *b, int *c)
{
    printf("Enter the Bill number : ");
    scanf("%d",a);
    printf("\nEnter the Meter number(99-999): ");
    do
    {
        scanf("%d",b);
    } while (*b<99 || *b>999);
    printf("Enter the units consumed : ");
    scanf("%d",c);
    return;
}

int main()
{
    int Bill_no, Meter_no, Num_of_units_cus;
    input(&Bill_no,&Meter_no,&Num_of_units_cus);
    incunits(&Num_of_units_cus);
    decunits(&Num_of_units_cus);
    printf("Total bill is : %.2f",calTbill(&Num_of_units_cus));
    cngmtrnbr(&Meter_no);
    if(checkmeterNbill(Meter_no,Bill_no)==1){
        printf("\nBoth are even or Both are odd.");
    }
    else printf("\nBoth are not even or Odd.");

    output(Bill_no,Meter_no,Num_of_units_cus);
    
    return 0;
}