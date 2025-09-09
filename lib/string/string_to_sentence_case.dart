String stringToSentenceCase(String sentence) {
  String output = '';
  sentence = sentence.toLowerCase();
  output = output + sentence[0].toUpperCase();
  for (int i = 1; i < sentence.length; i++) {
    if (sentence[i] == '.') {
      output = output + sentence[i];
      output = output + sentence[i + 1].toUpperCase();
      i = i + 2;
    }
    output = output + sentence[i];
  }
  return output;
}
