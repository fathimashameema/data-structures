int stringToInt(String word) {
  int number = 0;
  for (int i = 0; i < word.length; i++) {
    int digit = word.codeUnitAt(i) - '0'.codeUnitAt(0);
    number = number * 10 + digit;
  }
  return number;
}
