#include<stdio.h>
int main()
{
    int N1,N2;
    printf("Enter two numbers: ");
    scanf("%d %d",&N1, &N2);

    printf("The entered numbers are : %d, %d\n",N1,N2);

    int *p1=&N1;
    int *p2=&N2;

    int temp;
    temp = *p1;
    *p1 = *p2;
    *p2 = temp;

    printf("Swapped values of the numbers are : %d, %d",*p1,*p2);
    return 0;
}