#include<stdio.h>
 int main(){
    int r=7;

    for(int i=1; i<=r; i++){
        for(int j=1; j<=i; j++){
            printf(" ");
        }
        for(int k=1; k<=r-i; k++){
            if(i==1 || i==3 || i==5){
                printf("%d",k);
            }
            else printf("%d",i);
        }printf("\n");
    }
 }