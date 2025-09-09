String pascalToSnake(String text) {
  String snakeText = '';
  for (int i = 0; i < text.length; i++) {
    if (text[i] == text[i].toUpperCase() && i != 0) {
      snakeText = '${snakeText}_';
    }
    snakeText = snakeText + text[i].toLowerCase();
  }
  return snakeText;
}
