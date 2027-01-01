class Solution {
  int romanToInt(String s) {
    var roman = {
      'I': 1,
      'V': 5,
      'X': 10,
      'L': 50,
      'C': 100,
      'D': 500,
      'M': 1000,
    };
    var total = 0;
    for (var i = 0; i < s.length - 1; i++) {
      if (roman[s[i]]! < roman[s[i + 1]]!) {
        total -= roman[s[i]]!;
      } else {
        total += roman[s[i]]!;
      }
    }
    return total + roman[s[s.length - 1]]!;
  }
}

void main() {
  var solution = Solution();
  print(solution.romanToInt("III"));
  print(solution.romanToInt("IV"));
  print(solution.romanToInt("IX")); 
  print(solution.romanToInt("LVIII"));
  print(solution.romanToInt("MCMXCIV"));
}