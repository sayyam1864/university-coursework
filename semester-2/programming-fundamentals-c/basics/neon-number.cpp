#include <stdio.h> 

int main() { 
    int num; 
 
    printf("Enter a number: "); 
    scanf("%d", &num); 
 
    int square = num * num; 
    int sum_of_digits = 0; 
 
    while (square > 0) { 
        sum_of_digits += square % 10; 
        square /= 10; 
    } 
 
    // Check if the sum of digits is equal to the original number 
    if (sum_of_digits == num) { 
        printf("%d is a Neon Number.\n", num); 
    } else { 
        printf("%d is not a Neon Number.\n", num); 
    } 
 
    return 0; 
} 
 
 

