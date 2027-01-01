#include<stdio.h>
#include<string.h>

void ReplaceCharacters(char a[]){
    int i = 0;
    while(a[i] != '\0'){
        if(a[i] == '.' || a[i] == ','){
            a[i] = ' ';
        }
    }
    return;
}

void delete(char a[]){
    int N;
    
    scanf("%d",&N);

    int size = 0;
    int i = 0;
    while(a[i]!='\0'){
    size++;
    i++;
    }
    if(N <= size){
    a[size - N] = '\0';
    printf("The new string is : %s\n",a);
    }
    else printf("Entered number is greater than the word.\n");
   
    return;
}
int  isSoerted(char a[], char b[]){
    if(b[0] > a[0]){
        return 1;
    }
    else return 0;
}

void reverse(char a[])
{
    int size = 0;
    int i = 0;
    while(a[i]!=0)
    {
        size++;
        i++;
    }
    for(int i = 0, j=size-1; i<=j; i++,j--){
        char temp = a[i];
        a[i] = a[j];
        a[j] = temp;
    }

    printf("The reversed string is : %s\n",a);
    return;
}

int count(char a[], char b[])
{
    int count = 0;
    int i = 0;
    for(int i = 0; i<50; i++){
    if(a[i] >= 'A' && a[i] <= 'G' || b[i] >= 'A' && b[i] <= 'G'){
        count ++;
    }
    }
    return count;
}

void cbn(char a[], char b[],char c[])
{
    strcat(c,a);
    strcat(c," ");
    strcat(c,b);
    printf("The combined string is : %s\n",c);
    return;
}

void output(char b[])
{
    printf("You entered : %s\n", b);
    return;
}

void input(char a[])
{
    printf("Enter a string : ");
    gets(a);
    return;
}




int main()
{
    char Word1[50];
    char Word2[50];
    char combine[20];
    input(Word1);
    input(Word2);
    cbn(Word1,Word2,combine);
    printf("The number of words from A to B in both strings are : %d\n",count(Word1,Word2));
    int x = isSoerted(Word1,Word2);
    printf("%d\n",x);
    printf("input number of charcters(N) you want to delete from the end of the first string : ");
    delete(Word1);
    printf("input number of charcters(N) you want to delete from the end of the second string : ");
    delete(Word2);
    ReplaceCharacters(Word1);
    ReplaceCharacters(Word2);
    return 0;
}