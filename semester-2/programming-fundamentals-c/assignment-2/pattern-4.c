#include <stdio.h>

int main() {
    int num;
    int result;
    int count = 0;
    printf("Enter a number : ");
    scanf("%d",&num);

    if(num > 9 && num < 100){
        int first_digit = num / 10;
        int last_digit = num % 10;
        result = first_digit + last_digit;
        if(result < 10){
            printf("%d",result);
        }

        while(result >= 10){
            int F_d = result / 10;
            int L_d = result % 10;
            int result2 = F_d + L_d;
            if(result2 > 0 && result2 < 10){
                printf("%d",result2);
                        count++;
                        if(count == 1){
                            return 0;
                        }
                    }
        }
    }
}
