# Dictionary attack tool

Assignment 1 for Information Security. You type a secret word, and the program checks it against a list of the 10,000 most common passwords, then reports whether it was found, how many attempts it took and how long.

It only compares text on your own computer. It does not connect to any account, website or network. The point is to show how quickly a common password is guessed.

```bash
javac -d out src/main/java/*.java
java -cp out Main --wordlist Wordlists/10k-most-common.txt
```
