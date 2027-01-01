#include<stdio.h>
//9. Output Both Team Runs.This function will be called only one time from the main function.
void OutputBothTeamRuns(int a[20][6], int b[20][6])
{
    printf("\nTeam 1 runs are: ");
    for(int i = 0; i<20; i++){
        for(int j = 0; j<6; j++){
            printf(" %d",a[i][j]);
        }
    }

     printf("\nTeam 2 runs are: ");
    for(int i = 0; i<20; i++){
        for(int j = 0; j<6; j++){
            printf(" %d",b[i][j]);
        }
    }
    return;
}
// 8. Add Both Arrays Values in a new arry And Display
void AddBothArraysValuesAndDisplay(int SUM[20][6], int Team_1_Runs[20][6], int Team_2_Runs[20][6]) {
    printf("\nAdding values of Team 1 Runs and Team 2 Runs...\n");
    for (int i = 0; i < 20; ++i) {
        for (int j = 0; j < 6; ++j) {
            SUM[i][j] = Team_1_Runs[i][j] + Team_2_Runs[i][j];
        }
    }

   
    printf("\nSum of runs of both teams are:\n");
    for (int i = 0; i < 20; ++i) {
        for (int j = 0; j < 6; ++j) {
            printf("%d ", SUM[i][j]);
        }
        printf("\n");
    }
}

// 7. Output One Team Array
void OutputOneTEamArray(int a[20][6])
{
    for(int i = 0; i<20; i++){
        for(int j = 0; j<6; j++){
            printf(" %d",a[i][j]);
        }
    }
    return;
}
//6. Count and Display sum of runs on first three balls was greater than sum of last three balls of that over.
void CountandDisplay(int a[20][6])
{
    int sum1 = 0;
    int sum2 = 0;
    int count = 0;
    for(int i = 0; i < 20; i++){
        for(int j=0; j<3; j++){
            sum1 = sum1 + a[i][j];
        }
    }

    for(int i = 0; i < 20; i++){
        for(int j=3; j<6; j++){
            sum2 = sum2 + a[i][j];
        }
    }

    if(sum1 > sum2){
        count++;
    }
    printf("%d overs has more runs in their first three balls than their last three balls.\n",count);
    return;
}
//5. Display The Over Number following the pattern (1-0-0-0-0-0-1)
void DisplayTheOverNumber(int a[20][6])
{
    for(int i=0; i<20; i++){
        for(int j=0; j<6; j++){
            if(a[i][0] == 1 && a[i][1] == 0 && a[i][2] == 0 && a[i][3] == 0 && a[i][4] == 0 && a[i][5] == 1){
                printf("Over number %d follows the pattern(1-0-0-0-0-1).\n",i+1);
                return;
            }
            else printf("No Over follows the pattern(1-0-0-0-0-1).\n");
            return;
        }
    }
    return;
}
//4. Display The Winner Team Name
void WinnerTeam(int *a, int *b)
{
    if(*a > *b){
        printf("Team 1 is winner!\n");
    }
    else if(*b > *a){
    printf("Team 2 is winner!\n");
    }
    else printf("Match draw.");

    return;
}
//3. Calculate Total Runs
int sum(int a[20][6])
{
    int sum = 0;
    for(int i = 0; i < 20; i++){
        for(int j=0; j<6; j++){
            sum = sum + a[i][j];
        }
    }
    return sum;
}
//2. Input One Team Runs
void InputOneTeamRuns(int a[20][6])
{
    for(int i = 0; i < 20; i++){
        for(int j = 0; j < 6; j++){
            printf("Over number %d, ball number %d : ",i+1,j+1);
            scanf("%d",&a[i][j]);
        }
    }
    return;
}

int main()
{
    //1.First of all declare two arrays
    int  Team_1_Runs[20][6];
    int  Team_2_Runs[20][6];
    int SUM[20][6];
    printf("Enter runs of team 1 :\n");
    InputOneTeamRuns(Team_1_Runs);
    printf("Enter runs of team 2 :\n");
    InputOneTeamRuns(Team_2_Runs);
    int sum1 = sum(Team_1_Runs);
    int sum2 = sum(Team_2_Runs);
    WinnerTeam(&sum1, &sum2);
    printf("In team 1 runs : ");
    DisplayTheOverNumber(Team_1_Runs);
    printf("In team 2 runs : ");
    DisplayTheOverNumber(Team_2_Runs);
    printf("In team 1 runs : ");
    CountandDisplay(Team_1_Runs);
    printf("In team 2 runs : ");
    CountandDisplay(Team_2_Runs);
    printf("Team 1 runs are: ");
    OutputOneTEamArray(Team_1_Runs);
    printf("\nTeam 2 runs are: ");
    OutputOneTEamArray(Team_2_Runs);
    AddBothArraysValuesAndDisplay(SUM,Team_1_Runs,Team_2_Runs);
    OutputBothTeamRuns(Team_1_Runs,Team_2_Runs);
   
    return 0;
}