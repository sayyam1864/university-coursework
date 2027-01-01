import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;

public class DictionaryAttacker {

    public static AttackResult run(String secret, String wordlistPath) throws IOException {
        long attempts = 0;
        int lineNumber = 0;

        long startTime = System.currentTimeMillis();

        BufferedReader reader = new BufferedReader(new FileReader(wordlistPath));
        String line = reader.readLine();

        while (line != null) {
            lineNumber++;
            attempts++;

            String word = line.trim(); // remove extra spaces and the newline

            if (word.equals(secret)) {
                long endTime = System.currentTimeMillis();
                reader.close();
                return new AttackResult(true, word, lineNumber, attempts, endTime - startTime);
            }

            line = reader.readLine();
        }

        reader.close();
        long endTime = System.currentTimeMillis();
        return new AttackResult(false, null, -1, attempts, endTime - startTime);
    }
}