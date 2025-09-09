int firstOccurenceOfSubstring(String word, String substring) {
  for (int i = 0; i < word.length; i++) {
    String subword = '';
    for (int j = i; j < word.length; j++) {
      // if (word.substring(i, j) == substring) {
      //   return i;
      // }
      subword = subword + word[j];
      if (subword == substring) {
        return i;
      }
    }
  }
  return -1;
}
