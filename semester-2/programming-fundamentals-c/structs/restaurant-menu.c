#include<stdio.h>
struct Restaurant
{
    int RestaurantID;
    int DishesIDs[5]; 
    float DishesPrices[5];
    float TotalEarnings;
};

void input();
void showMenu();
void DisplayMostExpensiveDish();
void DisplayIDofDish();
void OrderDish_Function();
void UpdatePriceofDish();

int main(){
    struct Restaurant R[2];
    input(R);
    showMenu(R);
    DisplayMostExpensiveDish(R);
    DisplayIDofDish(R);
    OrderDish_Function(R);
    UpdatePriceofDish(R); 

    return 0;
}

void DisplayMostExpensiveDish(struct Restaurant R[]){

    float max = R[0].DishesPrices[0];
    for(int i=1; i<2; i++){
        for(int j=0; j<5; j++){
            if(R[i].DishesPrices[j] > max){
                max = R[i].DishesPrices[j];
            }
        }
    }
    printf("\nThe most expensive dish from both restaurants has price of : %.2f",max);
    return;
}

void showMenu(struct Restaurant R[]){
    int choice;
    printf("\nIf you want to give order in first restaurant press (0).\nIf you want to give order in second restaurant press (1).\n\nEnter your choice : ");
    scanf("%d",&choice);

    switch (choice)
    {
    case 0:
        printf("Dishes ID\tDishes prices");
        for(int i=0; i<5; i++){
            printf("\n%d\t\t%f",R[0].DishesIDs[i],R[0].DishesPrices[i]);
        }
        break;
    case 1:
        printf("Dishes ID\tDishes prices");
        for(int i=0; i<5; i++){
            printf("\n%d\t\t%f\n",R[1].DishesIDs[i],R[1].DishesPrices[i]);
        }
        break;
    
    default:
        printf("\nInvalid input!");
        break;
    }
    return;
}

void input(struct Restaurant R[2]){
    for(int i=0; i<2; i++){
    printf("Enter data for restaurant %d.....\n",i+1);
    printf("Enter restuarant ID : ");
    scanf("%d",&R[i].RestaurantID);
    for(int j=0; j<5; j++){
        printf("Enter Dish ID [%d] : ",j+1);
        scanf("%d",&R[i].DishesIDs[j]);
        printf("Enter Dishe Prices [%d] : ",j+1);
        scanf("%f",&R[i].DishesPrices[j]);
    }
    R[i].TotalEarnings = 0.0;
    
    }
    return;
}

void DisplayIDofDish(struct Restaurant A[]){
    for(int i=0; i<1; i++){
        for(int j=0; j<5; j++){
            if(A[i].DishesIDs[j] == A[i+1].DishesIDs[j]){
                printf("\nDish having ID %d exists in both restaurant.",A[i].DishesIDs[j]);
            }
        }
    }
    return;
}

void OrderDish_Function(struct Restaurant R[]){
    int choice;
    int Did;
    printf("\nIf you want to give order in first restaurant press (0).\nIf you want to give order in second restaurant press (1).\n\nEnter your choice : ");
    scanf("%d",&choice);

    switch (choice)
    {
    case 0:
        printf("Enter Dish ID : ");
        scanf("%d",&Did);
        for(int i=0; i<5; i++){
            if(R[0].DishesIDs[i] == Did){
                R[0].TotalEarnings += R[0].DishesPrices[i];
                printf("Dish ID %d is found. The total earing of the restaurant is %.2f",Did,R[0].TotalEarnings);
            }
        }
        break;
    case 1:
        printf("Enter Dish ID : ");
        scanf("%d",&Did);
        for(int i=0; i<5; i++){
            if(R[1].DishesIDs[i] == Did){
                R[1].TotalEarnings += R[1].DishesPrices[i];
                printf("Dish ID %d is found. The total earing of the restaurant is %.2f",Did,R[1].TotalEarnings);
            }
        }
        break;
    
    default:
        printf("\nInvalid input!");
        break;
    }
    return;
}

void UpdatePriceofDish(struct Restaurant R[2]) {
    int restaurantIndex, dishID, dishIndex;
    float newPrice;

    printf("\nEnter the index of the restaurant (0 for R[0] or 1 for R[1]): ");
    scanf("%d", &restaurantIndex);

    if (restaurantIndex >= 0 && restaurantIndex < 2) {
        printf("Enter the Dish ID: ");
        scanf("%d", &dishID);

        for (int i = 0; i < 5; i++) {
            if (R[restaurantIndex].DishesIDs[i] == dishID) {
                dishIndex = i;
                printf("Enter the new price for Dish %d: ", dishID);
                scanf("%f", &newPrice);

                R[restaurantIndex].DishesPrices[dishIndex] = newPrice;
                printf("Price of Dish %d in Restaurant %d updated successfully.\n", dishID, restaurantIndex + 1);
                return; 
            }
        }

        printf("Dish with ID %d not found in Restaurant %d.\n", dishID, restaurantIndex + 1);
    } else {
        printf("Invalid restaurant index.\n");
    }
    return;
}