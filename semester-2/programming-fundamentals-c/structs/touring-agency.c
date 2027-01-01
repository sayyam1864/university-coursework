#include<stdio.h>
struct TouringAgency 
{   
int TravelAgencyID;
int BusNumbers[5]; 
int BuildYear[5];
float BusKiloMetersTraveled[5];

};
int main()
{
    struct TouringAgency TA1;
    int Bnbr;

    printf("Enter travel agency ID : ");
    scanf("%d",&TA1.TravelAgencyID);

    printf("Enter Bus numbers : ");
    for(int i=0; i<=4; i++){
        scanf("%d",&TA1.BusNumbers[i]);
    }
    printf("Enter build year of Buses : ");
    for(int i=0; i<=4; i++){
        scanf("%d",&TA1.BuildYear[i]);
    }

     printf("Enter kilo meters traveled by the Buses : ");
    for(int i=0; i<=4; i++){
        scanf("%f",&TA1.BusKiloMetersTraveled[i]);
    }
    
    printf("Enter Bus number : ");
    scanf("%d",&Bnbr);
 
    for(int i=0; i<=4; i++){
        if(Bnbr == TA1.BusNumbers[i]){

        printf("The build year of the bus is %d And the distance traveled by the bus is %f\n",TA1.BuildYear[i],TA1.BusKiloMetersTraveled[i]);
        }
    }

    int min = TA1.BuildYear[0];
    int I3 = 0;
    float I4 = 0;
    for(int i = 0; i<=4; i++){
       if(TA1.BuildYear[i] < min){
        min = TA1.BuildYear[i];
       }
        I3 = TA1.BusNumbers[i];
        I4 = TA1.BusKiloMetersTraveled[i];
    }   
    printf("The oldest bus is : %d its number is %d And the distance traveled by the bus is %f\n",min,I3,I4);

    printf("The distance traveled by the buses in meters are : ");
    for(int i= 0; i<4; i++){
        printf("%.2f ",TA1.BusKiloMetersTraveled[i] * 1000);
    }
    
    int N,ND;
    printf("\nEnter bus number to change its distance traveled : ");
    scanf("%d",&N);
    printf("Enter new distance traveled : ");
    scanf("%f",&ND);
    for(int i=0; i<4; i++){
    if(N == TA1.BusNumbers[i]){
        TA1.BusKiloMetersTraveled[i] = ND;
        }
        printf("\nThe new distacne is : %f",TA1.BusKiloMetersTraveled[i]);
    }
    
    
    
    
    
    return 0;
}