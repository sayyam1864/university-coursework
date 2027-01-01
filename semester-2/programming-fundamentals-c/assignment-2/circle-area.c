#include<stdio.h>
float area(float b){
    float result = (3.14*b*b);
    return result;
}

float circumfracneCal(float a){
    float result = (2*3.14*a);
    return result;
}
int main(){
    float radius;
    printf("Enter radius: ");
    scanf("%f",&radius);
    float result = circumfracneCal(radius);
    printf("The circumfrance of the circle is: %.2f",result);
    float result2 = area(radius);
    printf("\nThe area of the circle is: %.2f",result2);
    return 0;

}