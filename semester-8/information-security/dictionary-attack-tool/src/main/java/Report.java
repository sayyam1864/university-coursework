public class Report {

    public static void print(AttackResult result) {
        System.out.println("------------------------------------");

        if (result.isMatched()) {
            System.out.println("Match found!");
            System.out.println("Word: " + result.getMatchedWord());
            System.out.println("Line number: " + result.getLineNumber());
            System.out.println("Total attempts: " + result.getTotalAttempts());
            System.out.println("Time taken: " + result.getTimeTakenMs() + " ms");

            // speed = attempts divided by seconds
            double seconds = result.getTimeTakenMs() / 1000.0;
            if (seconds == 0) {
                seconds = 0.001; // avoid dividing by zero for very fast matches
            }
            double speed = result.getTotalAttempts() / seconds;
            System.out.println("Speed: " + speed + " attempts per second");

        } else {
            System.out.println("Secret was not found in the wordlist.");
            System.out.println("Total attempts: " + result.getTotalAttempts());
            System.out.println("Time taken: " + result.getTimeTakenMs() + " ms");
        }

        System.out.println("------------------------------------");
    }
}