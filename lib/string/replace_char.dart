String replaceChar(String word, String char, String newChar) {
  String newWord = '';
  for (int i = 0; i < word.length; i++) {
    if (word[i] != char) {
      newWord = newWord + word[i];
    } else {
      newWord = newWord + newChar;
    }
  }
  return newWord;
}
