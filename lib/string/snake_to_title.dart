String snakeToTitle(String word) {
  String output = '';
  output = output + word[0].toUpperCase();
  for (int i = 1; i < word.length; i++) {
    if (word[i] == '_') {
      output = '$output ';
      output = output + word[i + 1].toUpperCase();
      i=i+2;
    }
    output = output + word[i];
  }
  return output;
}
