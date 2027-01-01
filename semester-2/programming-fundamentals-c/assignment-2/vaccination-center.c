#include <stdio.h>

int main() {
    int VaccinationCenterID;
    int VaccineIDs[5];
    int VaccineCount[5];
    int ChildAgeLimitForEachVaccine[5];

    // Step 2: Input values
    printf("Enter Vaccination Center ID: ");
    scanf("%d", &VaccinationCenterID);

    printf("Enter values for VaccineIDs, VaccineCount, and ChildAgeLimitForEachVaccine arrays:\n");
    for (int i = 0; i < 5; i++) {
        printf("VaccineID[%d]: ", i+1);
        scanf("%d", &VaccineIDs[i]);

        printf("VaccineCount[%d]: ", i+1);
        scanf("%d", &VaccineCount[i]);

        printf("ChildAgeLimit[%d]: ", i+1);
        scanf("%d", &ChildAgeLimitForEachVaccine[i]);
    }

    // Step 3: Display the VaccineID of the 1st vaccine that can be given to a 1-year-old child
    for (int i = 0; i < 5; i++) {
        if (ChildAgeLimitForEachVaccine[i] == 1) {
            printf("VaccineID for 1-year-old child: %d\n", VaccineIDs[i]);
            break;
        }
    }

    // Step 4: Display the VaccineID of the last vaccine that can be given to a 2-year-old child
    for (int i = 4; i >= 0; i--) {
        if (ChildAgeLimitForEachVaccine[i] == 2) {
            printf("VaccineID for 2-year-old child: %d\n", VaccineIDs[i]);
            break;
        }
    }

    // Step 5: Find the age at which the maximum vaccines are given
    int maxAge = 0, maxVaccines = 0;
    for (int i = 0; i < 5; i++) {
        if (VaccineCount[i] > maxVaccines) {
            maxVaccines = VaccineCount[i];
            maxAge = ChildAgeLimitForEachVaccine[i];
        }
    }
    printf("Age at which maximum vaccines are given: %d\n", maxAge);

    // Step 6: Check if Vaccine IDs are stored in ascending order
    int isAscending = 1;
    for (int i = 1; i < 5; i++) {
        if (VaccineIDs[i] < VaccineIDs[i - 1]) {
            isAscending = 0;
            break;
        }
    }
    printf("Vaccine IDs are stored in ascending order: %s\n", isAscending ? "Yes" : "No");

    // Step 7: Display Vaccine IDs not given to any child
    printf("Vaccine IDs not given to any child so far: ");
    for (int i = 0; i < 5; i++) {
        if (VaccineCount[i] == 0) {
            printf("%d ", VaccineIDs[i]);
        }
    }
    printf("\n");

    // Step 8: Display age limits of all vaccines
    printf("Age limits of all vaccines:\n");
    for (int i = 0; i < 5; i++) {
        printf("VaccineID %d: %d years\n", VaccineIDs[i], ChildAgeLimitForEachVaccine[i]);
    }

    // Step 9: Calculate and display the sum of VaccineCount values for 1-year-old vaccines
    int sumOneYearVaccines = 0;
    for (int i = 0; i < 5; i++) {
        if (ChildAgeLimitForEachVaccine[i] == 1) {
            sumOneYearVaccines += VaccineCount[i];
        }
    }
    printf("Sum of VaccineCount for 1-year-old vaccines: %d\n", sumOneYearVaccines);

    // Step 10: Create pointers P1 and P2, and compare their values
    int *P1 = &VaccineCount[0];
    int *P2 = &VaccineCount[4];
    printf("Comparison of values using pointers P1 and P2: %s\n", (*P1 == *P2) ? "SAME" : "DIFFERENT");

    return 0;
}
