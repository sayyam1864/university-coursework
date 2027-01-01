import java.io.FileReader;
import java.io.IOException;
import java.util.Properties;
import java.util.Scanner;

public class ArgumentParser {

    private String secret;
    private String wordlistPath;

    public String getSecret() {
        return secret;
    }

    public void setSecret(String secret) {
        this.secret = secret;
    }

    public String getWordlistPath() {
        return wordlistPath;
    }

    public void setWordlistPath(String wordlistPath) {
        this.wordlistPath = wordlistPath;
    }

    public static ArgumentParser parse(String[] args) {
        ArgumentParser result = new ArgumentParser();

        for (int i = 0; i < args.length; i++) {
            if (args[i].equals("--secret")) {
                result.setSecret(args[i + 1]);
                i++;
            } else if (args[i].equals("--wordlist")) {
                result.setWordlistPath(args[i + 1]);
                i++;
            } else if (args[i].equals("--config")) {
                String configPath = args[i + 1];
                i++;
                loadFromConfig(configPath, result);
            }
        }

        return result;
    }

    // reads secret and wordlist path from a simple .properties file
    private static void loadFromConfig(String configPath, ArgumentParser result) {
        Properties props = new Properties();
        try {
            FileReader reader = new FileReader(configPath);
            props.load(reader);
            reader.close();

            if (result.getSecret() == null) {
                result.setSecret(props.getProperty("secret"));
            }
            if (result.getWordlistPath() == null) {
                result.setWordlistPath(props.getProperty("wordlist"));
            }
        } catch (IOException e) {
            System.out.println("Could not read config file: " + configPath);
        }
    }

    // if user did not type --secret, we just ask them directly
    public static String askForSecret() {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter the target secret: ");
        return sc.nextLine();
    }
}