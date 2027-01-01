public class AttackResult {

    private boolean matched;
    private String matchedWord;
    private int lineNumber;
    private long totalAttempts;
    private long timeTakenMs;

    public AttackResult(boolean matched, String matchedWord, int lineNumber, long totalAttempts, long timeTakenMs) {
        this.matched = matched;
        this.matchedWord = matchedWord;
        this.lineNumber = lineNumber;
        this.totalAttempts = totalAttempts;
        this.timeTakenMs = timeTakenMs;
    }

    public boolean isMatched() {
        return matched;
    }

    public String getMatchedWord() {
        return matchedWord;
    }

    public int getLineNumber() {
        return lineNumber;
    }

    public long getTotalAttempts() {
        return totalAttempts;
    }

    public long getTimeTakenMs() {
        return timeTakenMs;
    }
}