#include <stdio.h>
#include <string.h>

struct Product {
    char name[50];
    int quantity;
    float price;
};

void displayMenu() {
    printf("\n==== Bakery Inventory Management System ====\n");
    printf("1. Display Inventory\n");
    printf("2. Add New Product\n");
    printf("3. Update Quantity or Price\n");
    printf("4. Save Inventory to File\n");
    printf("5. Load Inventory from File\n");
    printf("6. Exit\n");
}

void displayInventory(struct Product inventory[], int count) {
    if(count==0){
        printf("No Product Added Yet!\n");
    }else{
    printf("\n=== Inventory ===\n");
    printf("ID\tName\t\tQuantity\tPrice\n");
    for (int i = 0; i < count; i++) {
        printf("%d\t%s\t\t%d\t\t%.2f\n", i + 1, inventory[i].name, inventory[i].quantity, inventory[i].price);
    }
    }
}

void addProduct(struct Product inventory[], int *count) {
    printf("\nEnter product details:\n");

    int id = *count;

    printf("Name: ");
    scanf(" %[^\n]s", inventory[id].name);

    printf("Quantity: ");
    scanf("%d", &inventory[id].quantity);

    printf("Price: ");
    scanf("%f", &inventory[id].price);

    printf("Product added successfully!\n");

    (*count)++;
}

void updateProduct(struct Product inventory[], int count) {
    int id, choice;
    displayInventory(inventory, count);
    printf("\nEnter the ID of the product to update: ");
    scanf("%d", &id);

    if (id >= 1 && id <= count) {
        id--;

        printf("What do you want to update?\n");
        printf("1. Quantity\n");
        printf("2. Price\n");
        printf("Enter your choice: ");
        scanf("%d", &choice);

        switch (choice) {
            case 1:
                printf("Enter new quantity: ");
                scanf("%d", &inventory[id].quantity);
                printf("Quantity updated successfully!\n");
                break;
            case 2:
                printf("Enter new price: ");
                scanf("%f", &inventory[id].price);
                printf("Price updated successfully!\n");
                break;
            default:
                printf("Invalid choice\n");
        }
    } else {
        printf("Product not found with ID %d\n", id);
    }
}


void saveInventoryToFile(struct Product inventory[], int count) {
    FILE *file = fopen("inventory.txt", "a");
    if (file != NULL) {
        fwrite(inventory, sizeof(struct Product), count, file);
        fclose(file);
        printf("Inventory saved to file successfully!\n");
    } else {
        printf("Error: Unable to save inventory to file.\n");
    }
}

void loadInventoryFromFile(struct Product inventory[], int *count) {
    FILE *file = fopen("inventory.txt", "r");
    if (file != NULL) {
        *count = fread(inventory, sizeof(struct Product), 50, file);
        fclose(file);

        printf("Inventory loaded from file successfully!\n");
    } else {
        printf("Error: Unable to load inventory from file.\n");
    }
}

int main() {
    struct Product inventory[50];
    int count = 0;

    int choice;

    do {
        displayMenu();
        printf("Enter your choice: ");
        scanf("%d", &choice);

        switch (choice) {
            case 1:
                displayInventory(inventory, count);
                break;
            case 2:
                addProduct(inventory, &count);
                break;
            case 3:
                updateProduct(inventory, count);
                break;
            case 4:
                saveInventoryToFile(inventory, count);
                break;
            case 5:
                loadInventoryFromFile(inventory, &count);
                break;
            case 6:
                printf("Exiting the program. Goodbye!\n");
                break;
            default:
                printf("Invalid choice. Please try again.\n");
        }
    } while (choice != 6);

    return 0;
}
