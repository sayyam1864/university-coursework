#include<stdio.h>

 int main(){

    int BRC[3][5];
    for(int i=0; i<3; i++){
        for(int j=0; j<5; j++){
            printf("Enter Capacity of Building %d, room %d: ",i+1,j+1);
            scanf("%d",&BRC[i][j]);
        }
    }
    
    int max=BRC[0][0];
    int I=0, J=0;
    for(int i=0; i<3; i++){
        for(int j=0; j<5; j++){
            if(max<BRC[i][j])
            max=BRC[i][j];
            I=i+1;
            J=j+1;
        }
    }
    printf("Building %d , room %d has maximum capacity of %d.",I,J,max);
 }