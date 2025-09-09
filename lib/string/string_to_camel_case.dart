String stringToCamelCase(String word) {
  String output = '';
  output = output + word[0].toLowerCase();
  for (int i = 1; i < word.length; i++) {
    if (word[i] == ' ') {
      output = output + word[i + 1].toUpperCase();
      i ++;
    } else {
      output = output + word[i];
    }
  }
  return output;
}
