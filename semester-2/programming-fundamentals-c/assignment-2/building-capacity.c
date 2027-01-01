#include<stdio.h>

 int main(){

    // 1. First of all declare two dimensional array 
    int BRC[3][5];

    // 2. Then input all the values in BuildingsRoomsCapacity array
    for(int i=0; i<3; i++){
        for(int j=0; j<5; j++){
            printf("Enter Capacity of Building %d, room %d: ",i+1,j+1);
            scanf("%d",&BRC[i][j]);
        }
    }
    // 3. Then find and display the Room which has the maximum capacity
    int max=BRC[0][0];
    int i,j,I=1, J=1;
    for(i=0; i<3; i++){
        for(j=0; j<5; j++){
            if(max<BRC[i][j]){
            max=BRC[i][j];
            I=i+1;
            J=j+1;
            }
        }
    }
    printf("Building %d , room %d has maximum capacity of %d.",I,J,max);


    // 4. After that Display the Capacity of each room of 2nd Building(Row index-1).
        for(int i=1; i<=1; i++){
        for(int j=4; j>=0; j--){
            printf("\nCapacity of building 2 room %d is: %d",j+1,BRC[i][j]);
        }
    }
    // 5. Display the Building Nos, where their rooms capacities values are stored in following pattern(21, 23, 25, 27, 29)
   for(int i=0; i<3; i++){
    for(int j=0; j<5; j++){
        if(BRC[i][j]==(21+j*2)){
            printf("\nBuilding %d Follows the pattern (21,23,25,27,29).",i+1);
            break;
        }
    }
   }

// 6. User will input number of students. Then display the Room in entire school which can accommodate the V.
    int V;
    printf("\nEnter number of students: ");
    scanf("%d",&V);

    for(int i=0; i<3; i++){
        for(int j=0; j<5; j++){
            if(BRC[i][j]>=V){
                printf("\nBuilding %d, Room %d can accommodate %d students.",i+1,j+1,V);
                i=3;
                break;
            }
        }
    }

// 7. Display the Room Numbers of three consecutive Rooms of any building in entire school, which are all odd values.
    printf("\nRoom numbers of three consecutive odd rooms are: ");
    for(int i=0; i<3; i++){
        for(int j=0; j<5; j++){
           if(BRC[i][j]%2!=0&& BRC[i][j+1]%2!=0&& BRC[i][j+2]%2!=0){
            printf("\nRoom%d, Building %d.",j+1,i+1); 
            
           }
        }
    }

    // 8. Increment the last room capacity of all three buildings.
    for(int i=0; i<3; i++){
        BRC[i][4]++;
    }
    // 9. Display the values of BuildingsRoomsCapacity array.
    printf("\nUpdated values of the rooms are: \n");
    for(int i=0; i<3; i++){
        for(int j=0; j<5; j++){
            printf("%d ",BRC[i][j]);
        }printf("\n");
    }
    return 0;
 }