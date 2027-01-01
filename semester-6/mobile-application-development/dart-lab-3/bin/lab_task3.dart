List<String> generateParenthesis(int n) {
  List<String> result = [];
  void backtrack(String s, int open, int close) {
    if (s.length == n * 2) {
      result.add(s);
      return;
    }
    if (open < n) backtrack(s + '(', open + 1, close);
    if (close < open) backtrack(s + ')', open, close + 1);
  }
  backtrack('', 0, 0);
  return result;
}
void main(){
  int n = 4; // Example input
  List<String> parentheses = generateParenthesis(n);
  print(parentheses); // Output: ["((()))", "(()())", "(())()", "()(())", "()()()"]
}