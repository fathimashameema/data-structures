String longestWord(String sentence) {
  String longestWord = '';
  String currentWord = '';
  int maxLength = 0;
  for (int i = 0; i < sentence.length; i++) {
    if (sentence[i] != ' ') {
      currentWord = currentWord + sentence[i];
    }
    if (sentence[i] == ' ' || i == sentence.length - 1) {
      if (currentWord.length > maxLength) {
        longestWord = currentWord;
        maxLength = currentWord.length;
      }
      currentWord = '';
    }
  }

  return longestWord;
}
