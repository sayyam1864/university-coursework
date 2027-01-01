import java.io.File;
import java.io.IOException;

public class Main {

    public static void main(String[] args) {

        // step 1: read the command line arguments
        ArgumentParser parsed = ArgumentParser.parse(args);

        // step 2: if no secret was given, ask the user to type it
        if (parsed.getSecret() == null) {
            parsed.setSecret(ArgumentParser.askForSecret());
        }

        // step 3: make sure we have a wordlist path
        if (parsed.getWordlistPath() == null) {
            System.out.println("Error: please give a wordlist file using --wordlist");
            return;
        }

        // step 4: check that the file actually exists
        File file = new File(parsed.getWordlistPath());
        if (!file.exists()) {
            System.out.println("Error: wordlist file not found at " + parsed.getWordlistPath());
            return;
        }

        // step 5: run the dictionary attack
        try {
            AttackResult result = DictionaryAttacker.run(parsed.getSecret(), parsed.getWordlistPath());
            Report.print(result);
        } catch (IOException e) {
            System.out.println("Something went wrong reading the file: " + e.getMessage());
        }
    }
}