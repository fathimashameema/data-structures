String concatination(String word1, String word2) {
  // return word1 + word2;
  // String newString = '$word1 $word2';
  // return newString;
  StringBuffer buffer = StringBuffer();
  buffer.write(word1);
  buffer.write(word2);
   String newWord=buffer.toString();
  return newWord;
}
