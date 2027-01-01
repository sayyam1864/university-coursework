#include<stdio.h>
int main(){
	int h; 
	int y;
	int choice;
	printf("Enter number 1 : ");
	scanf("%d",&h);
	printf("Enter number 2 : ");
	scanf("%d",&y);
	printf("Enter 1 for multiplication\nEnter 2 for addition\nEnter 3 for subtraction\nEnter 4 for division.\n");
	printf("Enter : ");
	scanf("%d",&choice);
	switch (choice)
	{
	case 1:
		printf("There multiple is : %d",h*y);
		break;
	case 2:
		printf("There sum is : %d",h+y);
		break;
	case 3:
		printf("There subtraction is : %d",h-y);
		break;
	case 4:
		printf("There division is : %d",h/y);
		break;
	
	default:
		printf("Invalid input!");
		break;
	}
	
	return 0;
}