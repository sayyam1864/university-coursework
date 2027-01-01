#include<stdio.h>
void teamruns(int x[]){
    for(int i=0; i<2; i++){
        printf("Eneter value for %d : \n",i+1);
      scanf("%d",&x[i]);
     
    }
        return;
    
}
int main(){
   int team1[2];
   int team2[2];
   teamruns(team1);
   teamruns(team2);
    printf("The array for team 1 is : %d\n",team1);
    return 0;
}