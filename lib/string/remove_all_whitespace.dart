String removeWhiteSpace(String sentence) {
  String output = '';
  for (int i = 0; i < sentence.length; i++) {
    if (sentence[i] != ' ') {
      output = output + sentence[i];
    }
  }
  return output;
}
