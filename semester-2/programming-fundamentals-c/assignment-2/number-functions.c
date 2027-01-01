#include<stdio.h>
void output(int *x, int *y,int *z)
{
    printf("\nThe values of the numbers are : %d %d %d",*x,*y,*z);
    return;
}

void lst4dvsr(int a)
{
    int dvsr;
     printf("\nThe last four divisors of %d are : ",a);
     int count = 0;
    for(int i=a; i>=1; i--){
        if(a%i==0){
            dvsr = i;
            count++;
            if(count <= 4){
            printf("%d ",dvsr);
            }
        }
    }
    return;
}

void inconeNum(int a)
{
    a++;
    return;
}

void incNum(int *a,int *b,int *c)
{
    (*a)++;
    (*b)++;
    (*c)++;
    return;
}

int calfact(int a)
{
    int factorial=1;
    for(int i=1; i<=a; i++){
        factorial = factorial * i;
    }
     return factorial;
}

float calavg(int a, int b, int c)
{
    float average = (a + b + c)/(float)3;
   
        float grt=a;
        if(a>average){
            grt = a;
            printf("The number greater than the average is : %.2f\n",grt);
        }
        else if(b>average){
            grt = b;
            printf("The number greater than the average is : %.2f\n",grt);
        }
        else if(c>average){
            grt = c;
            printf("The number greater than the average is : %.2f\n",grt);
        } else printf("No number is greater than average!\n");
        
        return average;  
}

void inputThreeNumber(int *x,int *y, int *z)
{
    printf("Enter three numbers : ");
    scanf("%d %d %d",x,y,z);
    return;
}
int main()
{
    int N1,N2,N3;
    inputThreeNumber(&N1,&N2,&N3);
     int a1 = N1, a2 = N2, a3 = N3;
    printf("The average of the three numbers is : %.2f\n",calavg(N1,N2,N3));
    printf("The factorial of first number is : %d\n",calfact(N1));
    printf("The factorial of second number is : %d\n",calfact(N2));
    printf("The factorial of third number is : %d\n",calfact(N3));
    incNum(&N1,&N2,&N3);
    inconeNum(N1);
    inconeNum(N2);
    inconeNum(N3);
    lst4dvsr(N1);
    lst4dvsr(N2);
    lst4dvsr(N3);
    output(&N1,&N2,&N3);
    return 0;
}