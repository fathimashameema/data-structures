String removeChar(String word, String char) {
  if (word.isEmpty) {
    return '';
  }
  if (word[0] == char) {
    return word.substring(1);
  } else {
    return word[0] + removeChar(word.substring(1), char);
  }
}
