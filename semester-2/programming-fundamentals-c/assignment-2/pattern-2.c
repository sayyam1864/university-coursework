#include<stdio.h>
int main(){
    int space = 0;
    for(int i = 4; i>=1; i--){
        for(int k = 1; k<=space; k++){
            printf(" ");
        }
        for(int j=1; j<=(i*2) - 1; j++){
            printf("%d",j);
        }printf("\n");
        space++;
    }
    int space2 = 3;
    for(int i=1; i<=4; i++){
        for(int j=1; j<=space2; j++){
            printf(" ");
        }
    for(int k=1; k<=i*2-1; k++){
        printf("%d",k);
    }printf("\n");
    space2--;

    }
    return 0;
}