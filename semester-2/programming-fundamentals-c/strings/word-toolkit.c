#include <stdio.h>
#include <string.h>

void inputWord(char word[]);
void DisplayCombinedString(char word1[], char word2[]);
int CountWords(char word1[], char word2[]);
int IsSorted(char word1[], char word2[]);
void DeleteCharacters(char word[]);
void ReplaceCharacters(char word[]);
void SearchStringinBothWords(char word1[], char word2[]);
void Compare(char word1[], char word2[]);
void CheckCapitalAndSmallLetters(char word1[], char word2[]);
void OutputWord(char word[]);
void OutputWordInReverse(char word[]);
void CheckandInputWord(char word[]);

int main() {
    char Word1[50];
    char Word2[50];

    inputWord(Word1);
    inputWord(Word2);

    DisplayCombinedString(Word1, Word2);

    int count = CountWords(Word1, Word2);
    printf("Count of characters from 'A' to 'G' in both words: %d\n", count);

    int sorted = IsSorted(Word1, Word2);
    if (sorted)
        printf("The first characters of both words are in ascending order.\n");
    else
        printf("The first characters of both words are not in ascending order.\n");

    DeleteCharacters(Word1);
    DeleteCharacters(Word2);

    ReplaceCharacters(Word1);
    ReplaceCharacters(Word2);

    SearchStringinBothWords(Word1, Word2);

    Compare(Word1, Word2);

    CheckCapitalAndSmallLetters(Word1, Word2);

    OutputWord(Word1);
    OutputWord(Word2);

    OutputWordInReverse(Word1);
    OutputWordInReverse(Word2);

    CheckandInputWord(Word1);
    CheckandInputWord(Word2);

    return 0;
}

void inputWord(char word[]) {
    printf("Enter a word: ");
    scanf("%s", word);
}

void DisplayCombinedString(char word1[], char word2[]) {
    char combined[100];
    strcpy(combined, word1);
    strcat(combined, word2);
    printf("Combined String: %s\n", combined);
}

int CountWords(char word1[], char word2[]) {
    int count = 0;
    for (int i = 0; i < strlen(word1); i++) {
        if ((word1[i] >= 'A' && word1[i] <= 'G') || (word2[i] >= 'A' && word2[i] <= 'G')) {
            count++;
        }
    }
    return count;
}

int IsSorted(char word1[], char word2[]) {
    return (word1[0] <= word2[0]);
}

void DeleteCharacters(char word[]) {
    int N;
    printf("Enter the number of characters to delete from the end: ");
    scanf("%d", &N);

    int length = strlen(word);
    if (N >= length) {
        word[0] = '\0'; // Empty string
    } else {
        word[length - N] = '\0';
    }
}

void ReplaceCharacters(char word[]) {
    for (int i = 0; i < strlen(word); i++) {
        if (word[i] == '.' || word[i] == ',') {
            word[i] = ' ';
        }
    }
}

void SearchStringinBothWords(char word1[], char word2[]) {
    if (strstr(word1, "He") != NULL || strstr(word2, "He") != NULL) {
        printf("The sub-string 'He' is found.\n");
    }
}

void Compare(char word1[], char word2[]) {
    if (strcmp(word1, word2) == 0) {
        printf("Equal\n");
    } else {
        printf("Not Equal\n");
    }
}

void CheckCapitalAndSmallLetters(char word1[], char word2[]) {
    int capitalCount1 = 0, smallCount1 = 0;
    int capitalCount2 = 0, smallCount2 = 0;

    for (int i = 0; i < strlen(word1); i++) {
        if (word1[i] >= 'A' && word1[i] <= 'Z') {
            capitalCount1++;
        } else if (word1[i] >= 'a' && word1[i] <= 'z') {
            smallCount1++;
        }
    }

    for (int i = 0; i < strlen(word2); i++) {
        if (word2[i] >= 'A' && word2[i] <= 'Z') {
            capitalCount2++;
        } else if (word2[i] >= 'a' && word2[i] <= 'z') {
            smallCount2++;
        }
    }

    if (capitalCount1 > strlen(word1) / 2) {
        printf("Capital Letters in Word1\n");
    } else if (smallCount1 > strlen(word1) / 2) {
        printf("Small Letters in Word1\n");
    }

    if (capitalCount2 > strlen(word2) / 2) {
        printf("Capital Letters in Word2\n");
    } else if (smallCount2 > strlen(word2) / 2) {
        printf("Small Letters in Word2\n");
    }
}

void OutputWord(char word[]) {
    printf("Word: %s\n", word);
}

void OutputWordInReverse(char word[]) {
    printf("Word in Reverse: ");
    for (int i = strlen(word) - 1; i >= 0; i--) {
        printf("%c", word[i]);
    }
    printf("\n");
}

void CheckandInputWord(char word[]) {
    char ch;
    printf("Enter a character to check and input a new word: ");
    scanf(" %c", &ch);

    int count = 0;
    for (int i = 0; i < strlen(word); i++) {
        if (word[i] == ch) {
            count++;
        }
    }

    if (count > 1) {
        printf("Enter a new word: ");
        scanf("%s", word);
    }
}
