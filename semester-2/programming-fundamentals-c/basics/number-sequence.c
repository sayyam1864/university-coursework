#include <stdio.h>

int main() {
    int sequenceLength = 10, userInput,correctValue = 0,wrongInputs = 0,sum = 0;

    printf("Enter the first number: ");
    scanf("%d", &userInput);
    correctValue = userInput;
    sum += userInput;
    for (int i = 1; i < sequenceLength; ++i) {
        printf("Enter the next number in sequence: ");
        scanf("%d", &userInput);
        if (userInput != correctValue + 1) {
            userInput = correctValue + 1;
            wrongInputs++;
            if (wrongInputs > 2) {
                printf("Exceeded the allowed number of wrong inputs. Exiting...\n");
                break;
            }
        }
        sum += userInput;
        correctValue = userInput;
    }
    printf("Sum of numbers in sequence: %d\n", sum);
    return 0;
}
