bool isRotation(String word1, String word2) {
  String check = word1 + word1;
  if (word1.length != word2.length) {
    return false;
  }
  // if (check.contains(word2)) {
  //   return true;
  // }
  for (int i = 0; i < word1.length; i++) {
    String substring = check.substring(i, i + word1.length);
    if (substring == word2) {
      return true;
    }
  }
  return false;
}
