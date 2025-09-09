String pascalToTitle(String word) {
  String output = '';
  for (int i = 0; i < word.length; i++) {
    if (i != 0 && word[i] == word[i].toUpperCase()) {
      output = '$output ';
    }
    output = output + word[i];
  }
  return output;
}
