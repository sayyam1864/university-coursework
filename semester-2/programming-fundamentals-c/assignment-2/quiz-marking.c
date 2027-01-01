#include<stdio.h>

char CorrectAnswersofQuestions[6] = {'A','C','A','B','D','C'};
char StudentAnswersofQuestions[6];

void sameordif(char a[], char b[])
{
    int count = 0;
    for(int i=0; i < 6; ++i){

        if(a[i] == b[i]){
            count ++;
        }
    }
    
        if(count == 6){

            printf("Same Answers!");
            return;
        }
        else printf("Not same Answers!");
    return;
}

void count(char a[])
{
    int countA = 0, countB = 0, countC = 0, countD = 0;

    for (int i = 0; i < 6; ++i) {
        switch (a[i]) {
            case 'A':
                countA++;
                break;
            case 'B':
                countB++;
                break;
            case 'C':
                countC++;
                break;
            case 'D':
                countD++;
                break;
            default:
                break;
        }
    }

    printf("\nOccurrences of Options in CorrectAnswersofQuestions array:\n");
    printf("A: %d\n", countA);
    printf("B: %d\n", countB);
    printf("C: %d\n", countC);
    printf("D: %d\n", countD);
    return;
}

void SpecificAns(char a[])
{
    int index;
    printf("Enter the index(0-5) : ");
    for(int i=1; i<2; i++){
    scanf("%d",&index);
    
    if (index >= 0 && index < 6) {
        printf("\nCorrect answer for Question %d: %c\n", index + 1, a[index]);
        break;
    } else {
        printf("\nInvalid index. Index should be between 0 and 5. Reenter: ");
        i--;
    }
    }
    return;
}
void wronganswer(char a[], char b[])
{
    for(int i = 1; i < 6; ++i){
        if(a[i] != b[i]){
            printf("Student gave wrong answer of question number: %d\n",i+1);
        }
    }
    return;
}

void displaypassorfail(char a[], char b[])
{
    int count = 0;
    float percentage;
    for(int i = 0; i < 6; ++i){
        if(a[i] == b[i]){
            count++;
        }
    }
    percentage = (count/6.0) * 100.0;
     
    if(percentage >= 50.0){
        printf("Student is pass.\n");
    }
    else printf("Student is fail!\n");
    return;
}

void input(char a[6])
{
    printf("Input Student Answers of Questions(A/B/C/D).\n ");
    for(int i = 0; i < 6; i++)
    {
        printf("Enter Answer of Question number %d : ",i + 1);
        scanf(" %c", &a[i]);
    }
    return;
}

 int main()
 {
    input(StudentAnswersofQuestions);
    displaypassorfail(StudentAnswersofQuestions,CorrectAnswersofQuestions);
    wronganswer(StudentAnswersofQuestions,CorrectAnswersofQuestions);
    SpecificAns(CorrectAnswersofQuestions);
    count(CorrectAnswersofQuestions);
    sameordif(StudentAnswersofQuestions,CorrectAnswersofQuestions);
    return 0;
 }