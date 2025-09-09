String reverseWordsOrder(String sentence) {
  List<String> words = [];

  String reversed = '';
  String currentWord = '';

  for (int i = 0; i < sentence.length; i++) {
    if (sentence[i] == ' ' || i == sentence.length - 1) {
      currentWord = currentWord + sentence[i];
      words.add(currentWord);
      currentWord = '';
    }
    currentWord = currentWord + sentence[i];
  }
  for (int i = words.length - 1; i >= 0; i--) {
    reversed = reversed + words[i];
  }
  print(currentWord);
  print(words);
  return reversed;
}
