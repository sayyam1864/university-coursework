#include<stdio.h>
void input(int a[]){
    printf("Enter values: ");
    for(int i=0; i<5; i++){
        scanf("%d",&a[i]);
    }
    
    return;
}

int main(){
    int actorID[5];
    int actortimeD[5];
    input(actorID);
    input(actortimeD);
    
    return 0;
}