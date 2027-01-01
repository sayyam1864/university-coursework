#include <stdio.h>

int main() {

    //1.Declaration
    int ActorsID[5]; 
    int ActorsTimeDurationInMinutesInDrama[5];
    int Totaltime = 0;
    float Totalcost;
    int AtrID;

    //2.input
    printf("Enter Actors' IDs:\n");
    for (int i = 0; i < 5; ++i) {
        printf("Actor %d ID: ", i + 1);
        scanf("%d", &ActorsID[i]);
    }

    
    printf("\nEnter Actors' Time Duration in Minutes:\n");
    for (int i = 0; i < 5; ++i) {
        printf("Actor %d Time Duration (in minutes): ", i + 1);
        scanf("%d", &ActorsTimeDurationInMinutesInDrama[i]);
    }

    printf("\nActors' Information in the Drama:\n");
    printf("Actor ID\tTime Duration (in minutes)\n");
    for (int i = 0; i < 5; ++i) {
        printf("%d\t\t%d\n", ActorsID[i], ActorsTimeDurationInMinutesInDrama[i]);
    }

    //3.Total time in minutes
    for(int i = 0; i < 5 ; ++i){
    Totaltime = Totaltime + ActorsTimeDurationInMinutesInDrama[i];
    }
    printf("Time duration of acting of all actors in minutes is : %d\n",Totaltime);

    //4.Total cost of drama
    Totalcost = (Totaltime * 60) * 2.5;

    printf("Total cost of drama is : %.2f\n",Totalcost);

    //5.Actor id search
    printf("Enter actor ID to be searched : ");
    scanf("%d",&AtrID);

    int index = -1;
    for(int i = 0; i < 5; ++i){
    if(ActorsID[i] == AtrID){
        index = i;
        break;
    }
    }

     if (index != -1) {
        printf("Actor ID %d found at index %d.\n", AtrID, index);
    } else {
        printf("Actor ID %d not found in the array.\n", AtrID);
    }

    //6.swap first two even actorID's time duration
   int evenCount = 0;
    int evenIDs[2];
    for (int i = 0; i < 5 && evenCount < 2; ++i) {
        if (ActorsID[i] % 2 == 0) {
            evenIDs[evenCount] = i;
            evenCount++;
        }
    }

    // Swap the time duration values for the first two actors with even Actor IDs
    if (evenCount == 2) {
        int temp = ActorsTimeDurationInMinutesInDrama[evenIDs[0]];
        ActorsTimeDurationInMinutesInDrama[evenIDs[0]] = ActorsTimeDurationInMinutesInDrama[evenIDs[1]];
        ActorsTimeDurationInMinutesInDrama[evenIDs[1]] = temp;

        // Display updated information
        printf("\nActors' Information after swapping:\n");
        printf("Actor ID\tTime Duration (in minutes)\n");
        for (int i = 0; i < 5; ++i) {
            printf("%d\t\t%d\n", ActorsID[i], ActorsTimeDurationInMinutesInDrama[i]);
        }
    } else {
        printf("\nTwo even Actor IDs not found. No swapping performed.\n");
    }

    //8.Second maximum actor id
    int max, Smax;
      if (ActorsID[0] > ActorsID[1]) {
        max = ActorsID[0];
        Smax = ActorsID[1];
    } else {
        max = ActorsID[1];
        Smax = ActorsID[0];
    }
    for(int i = 0; i < 5; ++i){
        if (ActorsID[i] > max) {
            Smax = max;
            max = ActorsID[i];
        } else if (ActorsID[i] > Smax && ActorsID[i] != max) {
            Smax = ActorsID[i];
        }
   }

    printf("The second maximum Actor ID is : %d",Smax);

    //separate output values from both arrays
      printf("\nSeparate Output of Values:\n");
    printf("Actors' ID:\n");
    for (int i = 0; i < 5; ++i) {
        printf("%d\n", ActorsID[i]);
    }

    printf("\nActors' Time Duration (in minutes):\n");
    for (int i = 0; i < 5; ++i) {
        printf("%d\n", ActorsTimeDurationInMinutesInDrama[i]);
    }
    return 0;
}