String pascalToCamel(String word) {
  String output = '';
  output = output + word[0].toLowerCase();
  for (int i = 1; i < word.length; i++) {
    output = output + word[i];
  }
  return output;
}
