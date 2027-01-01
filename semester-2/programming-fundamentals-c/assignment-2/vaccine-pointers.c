#include<stdio.h>
void ptr(int a[])
{
    int *p1 = &a[0];
    int *p2 = &a[4];

    if(*p1 == *p2){
        printf("They are same!\n");
    }
    else printf("They are different.\n");
    return;
}

void calsum(int a[], int b[])
{
    int sum = 0;
    for(int i=0; i<5; i++)
    {
        if(a[i] ==  1){
            b[i] == a[i];
            sum = sum + 1;
        }
    }
    printf("%d vaccines can be given to 1 year child.\n",sum);
    return;
}

void asc(int a[])
{
    int count = 0;
    for(int i=0; i<4; i++){
        if(a[i]<a[i+1]){
            count ++;
        }
    }
    if(count == 4){
            printf("Yes.\n");
        }
        else printf("No.\n");
    return;
}

void maxVaccine(int a[])
{
    int count = 0;
    for(int i=0; i<5; i++){
        if(a[i] == a[i]){
            count++ ;
            printf("Age %d gets the most vaccine.\n",a[i]);
        }
    }
    return;
}


void searchforage2(int a[], int b[])
{
    int count = 0;
    for(int i=5; i>=0; i--){
        if(a[i] == 2){
            b[i] == a[i];
            printf("vaccaine number %d having id %d can be given to the child of age 2.\n", i+1, b[i]);
            break;
        }
    }
    return;
}

void searchforage1(int a[], int b[])
{
    for(int i=0; i<5; i++)
    {
        if(a[i] ==  1){
            b[i] == a[i];
            printf("vaccaine number %d having id %d can be given to the child of age 1.\n", i+1, b[i]);
            break;
        }
    }

    return;
}
void input(int *a,int b[], int c[], int d[])
{
    printf("Enter vaccination center IDs : ");
    scanf("%d",a);

     printf("Enter five vaccine IDs : ");
    for(int i=0; i<5; i++)
    {
        scanf("%d",&b[i]);
    }

    printf("Enter five Vaccine count : ");
    for(int i=0; i<5; i++){
        scanf("%d",&c[i]);
    }

     printf("Enter five Age limit for each child : ");
    for(int i=0; i<5; i++){
        scanf("%d",&d[i]);
    }
   
    return;
}
int main()
{
    int VaccinationCenterID;

    int VaccineIDs[5];
    int VaccineCount[5];
    int ChildAgeLimitForEachVaccine[5]; 
    //input(&VaccinationCenterID,VaccineIDs,VaccineCount,ChildAgeLimitForEachVaccine);
    searchforage1(ChildAgeLimitForEachVaccine,VaccineIDs);
    searchforage2(ChildAgeLimitForEachVaccine,VaccineIDs);
    maxVaccine(ChildAgeLimitForEachVaccine);
    asc(VaccineIDs);
    calsum(ChildAgeLimitForEachVaccine,VaccineCount);
    ptr(VaccineCount);
    return 0;
}