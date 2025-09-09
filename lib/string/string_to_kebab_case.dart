String stringToKebabCase(String word) {
  word = word.toLowerCase();
  String output = '';
  for (int i = 0; i < word.length; i++) {
    if (word[i] == ' ') {
      output = '$output-';
    } else {
      output = output + word[i];
    }
  }
  return output;
}
